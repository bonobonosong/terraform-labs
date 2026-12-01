resource "local_file" "abc" {
    for_each = {
        a = "content a"
        b = "content b"
    }
# local_file.abc["a"]

    content = each.value
    filename = "${path.module}/file_${each.key}.txt"
}