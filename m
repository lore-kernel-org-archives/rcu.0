Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671224;
	b=ifgcK5mDdyd13JeE38OKtVzJokVrARCjfLjureLRM4TirC4BxYOgbQO3OSKmE2+yF4fI
	 ob+vc4VqoEmtFpqYg5wZ8K2Ly7CrNmcN3lmhrY4MCpJfP+C4Yk6soCqykTkZ8CJ0aTRiP
	 ZpYpDWQseb2YdeqoICKpuEM6FzsYZSk3Avq+BeFbOQ0yjIc64QYcxykbNu6nD+RI6Hids
	 AmHlNAvqNiFLcx8xBC/HEWLeZccMPOmy2KjbfKBmSuhsr6qFaUbx0kvb2HZLNSFP2scgK
	 awxn9FbLtjwbK2S1tqFD7Zc6J/xWfoeChRUf/Hb8bsVghMvOpu+NyfdSwXxsa+oTg/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671224;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Il7m8Yz4I5i7VBmLhsuktx2kfqUkYv1MGlUHfBbNNXU=;
	b=fX5b1jMdP0+qsTSrFe+qIoZmraVSzC8f7NwEtA6f7xlxsYg017F+W11/NStSBS6zdNXW
	 i67qhSf/k/P/E2CMnQx1zjhdcvSchSy2zYNnXLpuuSGyHAKcahKwP13tfY7mEVuu6Gn/0
	 JMk7wCaO8YC/lGXU6fCBRrbQM5depUeu3tZjyzpa31eLoKnPBxSlcerabgrsm2S1MAwO7
	 DhOSswKYLe9BP/Mt02EcpZ0Fz1CwlPshygJUVQYY6ccTH15G91m/PPtls+WRDqXAcRn98
	 mJBEPv++DHLkH1AO0gqVBVPAe91XchDzzqzH6tTna9rbOdM6AVlaoQIRcbF9Vib2ICA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pbx45UFo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1FFD606A686;
	Mon,  7 Dec 2026 19:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pbx45UFo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9721F1F0093B;
	Mon,  7 Dec 2026 19:20:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671223;
	bh=Il7m8Yz4I5i7VBmLhsuktx2kfqUkYv1MGlUHfBbNNXU=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=Pbx45UFoCQ5fJW8Xw5ClWA80p1lQsU0dRVqKVHHznbHVLMHTR3aFIY7xoEt5sEcxX
	 oUVqJcFlMUPfuJX6o1q16g+e/GTel+QubPeJz0gzKDfe39jtjvR6sQmbU/BitGrVFr
	 gJ+Q1V3XE4dTahVM00ftB/c12Y8H1eSJyWbGW0r7UzCQV5XK9GNYpUSeyrBo+P6PeN
	 ydZFEICA5e3BR82PcS8hrH65qtypBA8+9iw7CPfVEJiMqrGRXrpGaUFtwj2ySUNOzw
	 A/4mMnFtQCQ80R+m1QWvw05NkyGug5V6jn3tJnOrAzJKckLiyPZAENGNXOjTIPAOY5
	 t4i8jY06SGI9A==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 4DBD8CE08D3; Mon,  7 Dec 2026 11:20:23 -0800 (PST)
Date: Mon, 7 Dec 2026 11:20:23 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Kunwu Chan <kunwu.chan@gmail.com>
Cc: rcu@vger.kernel.org, dwmw2@infradead.org, jiangshanlai@gmail.com,
	josh@joshtriplett.org, work@onurozkan.dev, rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com, dave@stgolabs.net, jfern@kernel.org,
	frederic@kernel.org, neeraj.upadhyay@kernel.org, boqun@kernel.org,
	urezki@gmail.com, qiang.zhang@linux.dev, puranjay@kernel.org,
	shuah@kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 12/17] rcutorture: Check NMI coverage
Message-ID: <186505af-83ed-4a4d-9c6f-27bc8257181f@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
 <20261201161815.1637481-13-kunwu.chan@gmail.com>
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
In-Reply-To: <20261201161815.1637481-13-kunwu.chan@gmail.com>

On Wed, Dec 02, 2026 at 12:18:10AM +0800, Kunwu Chan wrote:
> Periodic statistics use printk continuations and can split across
> console lines. Emit a single NMI coverage summary after the perf
> events and statistics thread stop and the callback barrier completes.
> 
> Require one valid summary followed by SUCCESS from the same flavor.
> Return 0 if the requested coverage is present or 4 if it is absent.
> Return 1 if the record is invalid or missing, or the run failed.
> 
> Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
> ---
>  kernel/rcu/rcutorture.c                       | 22 ++++++
>  .../rcutorture/bin/kvm-recheck-nmi.sh         | 72 +++++++++++++++++++
>  2 files changed, 94 insertions(+)
>  create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi.sh
> 
> diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> index 8905abe8725e..60c2f4cdccc6 100644
> --- a/kernel/rcu/rcutorture.c
> +++ b/kernel/rcu/rcutorture.c
> @@ -3468,6 +3468,27 @@ rcu_torture_stats_print(void)
>  	writer_gp_snap = writer_gp;
>  }
>  
> +/* Print one complete record after the NMI sources stop and callbacks drain. */
> +static void rcu_torture_nmi_coverage_print(void)
> +{
> +	unsigned long count, samples = 0;
> +	unsigned int too_old = 0;
> +	int i;
> +
> +	for (i = 0; i < ARRAY_SIZE(rcu_torture_nmi_pipe); i++) {
> +		count = atomic_long_read(&rcu_torture_nmi_pipe[i]);
> +		samples += count;
> +		if (i > 1 && count)
> +			too_old = 1;
> +	}
> +	pr_alert("%s%s NMI coverage: reads=%lu samples=%lu too-old=%u calls=%lu callbacks=%lu\n",
> +		 torture_type, TORTURE_FLAG,
> +		 (unsigned long)atomic_long_read(&n_rcu_torture_nmi_read),
> +		 samples, too_old,
> +		 (unsigned long)atomic_long_read(&n_rcu_torture_nmi_call),
> +		 (unsigned long)atomic_long_read(&n_rcu_torture_nmi_cb));
> +}
> +
>  /*
>   * Periodically prints torture statistics, if periodic statistics printing
>   * was specified via the stat_interval module parameter.
> @@ -4730,6 +4751,7 @@ rcu_torture_cleanup(void)
>  	rcu_torture_mem_dump_obj();
>  
>  	rcu_torture_stats_print();  /* -After- the stats thread is stopped! */
> +	rcu_torture_nmi_coverage_print();
>  
>  	if (err_segs_recorded) {
>  		pr_alert("Failure/close-call rcutorture reader segments:\n");
> diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi.sh
> new file mode 100755
> index 000000000000..8a0e2fbc0660
> --- /dev/null
> +++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi.sh
> @@ -0,0 +1,72 @@
> +#!/bin/bash
> +# SPDX-License-Identifier: GPL-2.0-only
> +#
> +# Usage: kvm-recheck-nmi.sh resdir [readers|calls|both]
> +# Exit codes are 0 for coverage, 1 for failure, and 4 for untested.

Could you please expand on this?

As I understand it, the idea is to run this after a kvm.sh run in order
to check for proper testing of NMIs.  Although the "resdir" above could
be interpreted as implying this, it would be good to let the reader know
the intent.

Also, a natural question that someone reading this might ask is "wouldn't
this be smaller and simpler if incorporated directly into rcutorture.c?"
Presumably, the difficulty is making rcutorture.c work out whether the
system that it is running on supports NMIs.  But either way, *something*
needs to make this supports-NMIs determination.  How should the person
reading this comment header make this determination?

Or am I missing the purpose of this script?

							Thanx, Paul

> +# Author: Kunwu Chan <kunwu.chan@gmail.com>
> +
> +resdir="${1-}"
> +mode="${2-both}"
> +case "$mode" in
> +readers|calls|both) ;;
> +*) echo "Usage: $0 resdir [readers|calls|both]" >&2; exit 1 ;;
> +esac
> +if test -z "$resdir" || test ! -f "$resdir/console.log" ||
> +   test ! -r "$resdir/console.log"
> +then
> +	echo "FAIL: unreadable console.log in $resdir" >&2
> +	exit 1
> +fi
> +
> +LC_ALL=C awk -v mode="$mode" '
> +function fail(message) { print "FAIL: " message; exit 1 }
> +function skip(message) { print "SKIP: " message; exit 4 }
> +{
> +	sub(/\r$/, "")
> +	sub(/^\[[[:space:]]*[0-9]+\.[0-9]+\][[:space:]]*/, "")
> +	sub(/^\[[[:space:]]*[CT][0-9]+\][[:space:]]*/, "")
> +}
> +/printk messages dropped/ { dropped = 1 }
> +/^[^[:space:]]+-torture:[[:space:]]+NMI coverage:([[:space:]]|$)/ {
> +	if (++summaries != 1 || results || NF != 8 ||
> +	    $4 !~ /^reads=(0|[1-9][0-9]*)$/ ||
> +	    $5 !~ /^samples=(0|[1-9][0-9]*)$/ ||
> +	    $6 !~ /^too-old=[01]$/ ||
> +	    $7 !~ /^calls=(0|[1-9][0-9]*)$/ ||
> +	    $8 !~ /^callbacks=(0|[1-9][0-9]*)$/) {
> +		malformed = 1
> +		next
> +	}
> +	flavor = $1
> +	reads = substr($4, 7)
> +	samples = substr($5, 9)
> +	too_old = ($6 == "too-old=1")
> +	calls = substr($7, 7)
> +	callbacks = substr($8, 11)
> +}
> +/^[^[:space:]]+-torture:(---)?[[:space:]]+End of test:/ {
> +	result_flavor = $1
> +	sub(/---$/, "", result_flavor)
> +	if (++results != 1 || result_flavor != flavor || $5 !~ /^SUCCESS:?$/)
> +		bad_result = 1
> +}
> +END {
> +	if (dropped) fail("console reports dropped printk messages")
> +	if (!summaries) fail("missing final NMI coverage summary")
> +	if (malformed) fail("invalid, duplicate or misplaced NMI coverage summary")
> +	if (bad_result || !results) fail("missing matching successful test completion")
> +	if (too_old) fail("NMI reader observed a too-old object")
> +	# Compare decimal strings exactly, including counts beyond awk precision.
> +	if (length(samples) > length(reads) ||
> +	    (length(samples) == length(reads) && "n" samples > "n" reads))
> +		fail("NMI object samples exceed reader count")
> +	if (mode != "readers" && "n" calls != "n" callbacks)
> +		fail("NMI callback count differs after cleanup")
> +	if (mode != "calls" && samples == "0")
> +		skip("no protected object sampled from NMI")
> +	if (mode != "readers" && calls == "0")
> +		skip("no callback submitted from NMI")
> +	printf "PASS: NMI reads=%s object-samples=%s calls=%s callbacks=%s\n", \
> +		reads, samples, calls, callbacks
> +}' < "$resdir/console.log"
> -- 
> 2.43.0
> 
