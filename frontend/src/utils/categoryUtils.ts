// Literal syntax (preferred for static patterns)
const EMOJI_REGEX: RegExp = /(\u00a9|\u00ae|[\u2000-\u3300]|\ud83c[\ud000-\udfff]|\ud83d[\ud000-\udfff]|\ud83e[\ud000-\udfff])/;

/**
 * Sort expenses by date
 */
export function checkInputIfEmoji (emoji_input : string) {
    
    const isEmoji : boolean = EMOJI_REGEX.test(emoji_input);

    return isEmoji;
  }