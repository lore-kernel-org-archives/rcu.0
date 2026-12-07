Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669212;
	b=36GpgMljYDQHxsnt5UxqOGNkQfeXA3Bi6UqjRxycaLtCqFMMWnK4XWmuQQdYYqRviZ/n
	 9CCfa1BEKxVXthpr5cTeVYotJuAZ6l/j1KKFseBgTu3v17mFDlkqsidiinjIGbr4GfW6Y
	 VGN00UXIkZ61jStvnt34xp7C0NJHmjs9Ara0Bma5tKaPaDuGq4owBfHKg+ZaLBAJkEiBk
	 W7oUVnywjNDYJzc4WfeXeIlKJbjbZNhB96hcyVLoZWztJ9Kv9jtJhdT7InIkyrS1094Sg
	 qIaJ40HIl1+cJEzWjRZGOwV1VNq5aE+EYZv0NORYJMefrYTrRB7zD6aRBIvdb1bWPgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669212;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=xmY7WwPHUwG74yF77qIUr/NZq6+hiz6LAk7RY51NrSE=;
	b=Qt7kbsHOW26tpWLaunVm4e0srkeqcfEkgfJhLlscDasXN6GJjHTSFhtbwF9QN3qCZ9yB
	 ++UEtuIlusAK+lc0h7sWwurLikjJfpTw8k2QiTi7tGuH6FX5asGmkkZPrbwbyVjzjQfyf
	 rmzHjkE3x+VrkIGbB5qkkLEKGFZrxp90M0RbJ89o+AX4Hya9IWwftdBpgyinLIrmfTT22
	 J6KEh57qwxXQPdpDayinjm9xBXeTglTukoAFQUHL5eBQTBxojEK95E4BIT7yTbzXJ7G4e
	 HDGvvDqHBXrbT/oEYAofdiX9zBAiaEdV4KE9ED2YkfhVIuDP0ZBCn5zXUvnJbsirf7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BBHyhUFa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E825606A31D;
	Mon,  7 Dec 2026 18:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BBHyhUFa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 087DD1F00936;
	Mon,  7 Dec 2026 18:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669212;
	bh=xmY7WwPHUwG74yF77qIUr/NZq6+hiz6LAk7RY51NrSE=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=BBHyhUFacLulrPF5rpR3UsZLsalNnNy+/loGvkOZpfyAjxKQM4eQ7qvxYYqkrrLD5
	 jm601I5c9yD6/Jnz6aCfKKb7UYMTkYgUMSjreGnBjaGI8f+oX8PXa9rTa+cGYZmZrf
	 6cWVVCcTpNhp8TOsIe1YU0yuC8KyKoKvdIxLDZVvPbRTUjeaFblTcrxdhGaLx6777T
	 kakviwMSZxAxLqMjBIxXB0LmQApv4zcgGncmsNxMrNtBnVAxE9/uOEXuI57WtcESZZ
	 dvBvlQ60iYD7+LZvrpQEnprhSdQRZOORmNs3Endzh3qwCkzJ1osDVmZnlyPUNGnS7Y
	 TXCoNWVIbl2Ug==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id CA72CCE08D3; Mon,  7 Dec 2026 10:46:51 -0800 (PST)
Date: Mon, 7 Dec 2026 10:46:51 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Kunwu Chan <kunwu.chan@gmail.com>
Cc: rcu@vger.kernel.org, dwmw2@infradead.org, jiangshanlai@gmail.com,
	josh@joshtriplett.org, work@onurozkan.dev, rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com, dave@stgolabs.net, jfern@kernel.org,
	frederic@kernel.org, neeraj.upadhyay@kernel.org, boqun@kernel.org,
	urezki@gmail.com, qiang.zhang@linux.dev, puranjay@kernel.org,
	shuah@kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 05/17] rcutorture: Add selftests for console writer
 progress
Message-ID: <4bf8cc09-20a9-42af-a04d-b640b785a32d@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
 <20261201161815.1637481-6-kunwu.chan@gmail.com>
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201161815.1637481-6-kunwu.chan@gmail.com>

On Wed, Dec 02, 2026 at 12:18:03AM +0800, Kunwu Chan wrote:
> Cover legacy writer-progress detection in parse-console.sh before
> changing how it compares or interprets counters.
> 
> Require each parser invocation to exit successfully, then check the
> diagnostic generated for that case.  Clear any previous diagnostic so a
> reused result directory cannot supply a stale expected failure.
> 
> Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
> ---
>  .../bin/parse-console-progress-test.sh        | 72 +++++++++++++++++++
>  1 file changed, 72 insertions(+)
>  create mode 100755 tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
> 
> diff --git a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
> new file mode 100755
> index 000000000000..bc51b598291c
> --- /dev/null
> +++ b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
> @@ -0,0 +1,72 @@
> +#!/bin/bash
> +# SPDX-License-Identifier: GPL-2.0-only
> +#
> +# Check writer progress through parse-console.sh and its diagnostic files.
> +# Usage: parse-console-progress-test.sh [parse-console.sh [result-directory]]
> +#
> +# Author: Kunwu Chan <kunwu.chan@gmail.com>
> +
> +set -u
> +
> +bindir="$(cd -- "$(dirname -- "$0")" && pwd)"
> +parser="${1:-$bindir/parse-console.sh}"
> +if test "$#" -gt 1
> +then
> +	t="$2"
> +	mkdir -p "$t"
> +else
> +	t="$(mktemp -d "${TMPDIR-/tmp}/parse-console-progress-test.XXXXXX")" || exit 1
> +	trap 'rm -rf "$t"' EXIT
> +fi
> +mkdir -p "$t/tmp"
> +t="$(cd -- "$t" && pwd)"
> +nchecks=0
> +nfailed=0
> +
> +stats () {
> +	printf '[   %s] srcud-torture: rtc: ffff888012345678 ver: %s tfle: 0 %s\n' \
> +		"${3:-5.000000}" "$1" "$2"

The point of this is to generate fake console.log data to test the
torture-tests' console-progress checks?

							Thanx, Paul

> +}
> +
> +check () {
> +	local name="$1" expected="$2" pattern="${3:-.}" actual status
> +	local dir="$t/$name"
> +
> +	mkdir -p "$dir"
> +	cat > "$dir/console.log"
> +	printf 'srcud-torture: End of test: SUCCESS\n' >> "$dir/console.log"
> +	rm -f -- "$dir/console.log.diags" || exit 1
> +	# The parser reports these console failures through its diagnostics.
> +	TORTURE_SUITE=rcu LC_ALL=C TMPDIR="$t/tmp" PATH="$bindir:$PATH" \
> +		bash "$parser" "$dir/console.log" "$name" > "$dir/output" 2>&1
> +	status=$?
> +	printf '%s\n' "$status" > "$dir/exit-status"
> +	actual=pass
> +	if test -s "$dir/console.log.diags"
> +	then
> +		actual=fail
> +	fi
> +	nchecks=$((nchecks + 1))
> +	if test "$status" -eq 0 && test "$actual" = "$expected" &&
> +	   { test "$expected" = pass || grep -Eq "$pattern" "$dir/console.log.diags"; }
> +	then
> +		echo "ok $nchecks - $name"
> +	else
> +		echo "not ok $nchecks - $name (parser exit $status, $actual, expected $expected)"
> +		cat "$dir/output"
> +		if test -f "$dir/console.log.diags"
> +		then
> +			cat "$dir/console.log.diags"
> +		fi
> +		nfailed=$((nfailed + 1))
> +	fi
> +}
> +
> +check legacy-progress pass < <(stats 106 ''; stats 107 '')
> +check legacy-stall fail 'GP HANG' < <(stats 106 ''; stats 106 '')
> +check legacy-regression fail 'BAD SEQ' < <(stats 107 ''; stats 106 '')
> +check legacy-nonnumeric fail 'BAD SEQ' < <(stats 106 ''; stats broken '')
> +check legacy-initial-zero fail 'BAD SEQ|GP HANG' < <(stats 0 ''; stats 1 '')
> +
> +echo "1..$nchecks"
> +test "$nfailed" -eq 0
> -- 
> 2.43.0
> 
