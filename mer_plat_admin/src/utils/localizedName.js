// +----------------------------------------------------------------------
// | 业务名称多语言：默认语言存在 name，其它语言存在 nameJson
// +----------------------------------------------------------------------

/**
 * 按当前语言取文案，未配置时回退默认文本
 */
export function getLocalizedText(defaultText, json, locale) {
  const lang = locale || 'zh-cn';
  if (json) {
    try {
      const obj = typeof json === 'string' ? JSON.parse(json) : json;
      const val = obj[lang];
      if (val) return val;
    } catch (e) {
      // 解析失败时回退默认文案
    }
  }
  return defaultText || '';
}

/**
 * 按当前语言取名称，未配置时回退默认 name
 */
export function getLocalizedName(row, locale) {
  return getLocalizedText(row ? row.name : '', row ? row.nameJson : '', locale);
}

/**
 * 复制分类树并把 name 替换为当前语言
 */
export function localizeNamedTree(nodes, locale, childrenKey = 'childList') {
  if (!Array.isArray(nodes)) return [];
  return nodes.map((node) => {
    const item = { ...node, name: getLocalizedName(node, locale) };
    if (node[childrenKey] && node[childrenKey].length) {
      item[childrenKey] = localizeNamedTree(node[childrenKey], locale, childrenKey);
    }
    return item;
  });
}
