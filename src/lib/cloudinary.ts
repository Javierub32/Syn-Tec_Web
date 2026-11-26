export function imageUrl(url: string, width: number): string {
  return url.replace('/upload/', `/upload/f_webp,q_auto,w_${width}/`);
}
