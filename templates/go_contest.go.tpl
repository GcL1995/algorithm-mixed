// __TITLE__
// __URL__
//
// Time Complexity: __TIME__
// Space Complexity: __SPACE__
package main

import (
	"bufio"
	"os"
)

func solve(in *bufio.Reader, out *bufio.Writer) {
	// TODO: Parse input from in and write output to out.
}

func main() {
	in := bufio.NewReaderSize(os.Stdin, 1<<20)
	out := bufio.NewWriterSize(os.Stdout, 1<<20)
	defer out.Flush()

	solve(in, out)
}
