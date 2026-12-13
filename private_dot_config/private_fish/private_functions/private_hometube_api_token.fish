function hometube_api_token
  if not command -q op
    printf 'op is not installed\n' >&2
    return 1
  end
  set -l ref_file ~/.config/hometube/api-token-ref
  if not test -r $ref_file
    printf 'hometube: missing %s\n' $ref_file >&2
    return 1
  end
  set -l token (op read (string trim < $ref_file) 2>/dev/null)
  if test -z "$token"
    printf 'could not read the HomeTube API token\n' >&2
    return 1
  end
  printf '%s' $token
end
