import type { BlogEntry } from "@/utils/blog";
import { classifyPostTags, type ClassifiedTags } from "@/utils/blogTags";
import { cleanPostTitle } from "@/utils/title";

const cache = new Map<string, ClassifiedTags>();

/**
 * 分類一篇文章。每個文章頁都要用全部文章的分類來挑相關文章，
 * 所以正式建置時每篇只算一次；開發時不快取，改了文章才會立刻反映。
 */
export function classifyPost(post: BlogEntry): ClassifiedTags {
  const cached = import.meta.env.PROD ? cache.get(post.id) : undefined;
  if (cached) return cached;
  const classified = classifyPostTags({
    title: cleanPostTitle(post.data.title),
    description: post.data.description,
    body: post.body,
    tags: post.data.tags,
  });
  cache.set(post.id, classified);
  return classified;
}
