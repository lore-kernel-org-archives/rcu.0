Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681767;
	b=w3djrfZge/i094Vq8fq7zRQhWyLipREwTCXefb3Tb6RdPyURghL+7QqgNierfh+Fjgh1
	 rE32kjoAgo8E6EBa5vXzOGmtELNPp5nAjvrhHfkWF0ODcFfTQWoLQQYXJzlD3HGLT87PU
	 P3cp2Nj5HAwHM34v4ke3qpkVogzv+/oK1G22lTpGrCsFoqvU95u709xty4FGRvoAkqUFU
	 3eD8dTE02jZb4M7aIvVbH7PjQd5VzAY7OaJ9gMV4gJQHfldfsUA3xukaUbEYlWtNfoROV
	 bW8E23SbwvAAr7p0S1o0vUVE2HnzOuAsWftan0kqsoyRqMi4eFGiZGQ3ZfDhxlMjBAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681767;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/VHi22aipAeJWSoVDc8+iQ6Z5cuFG9LIaJMzU9lEOVg=;
	b=X+TfdpvvDgZPn+zqUWODVbMMBdUwu3hgwb+18bY8qgAe3x+xC9zioWm1PKN7rVuAXxF6
	 UEF/9WLibyBMdpD438vPHfcHHah+nwrrPbB3V02lJJz2GNhl5t3suEidxU6mrbpRxUfdK
	 tSmJLAknjOT2V/44BgqPXPLdsb0zvNVvVe7/VUXIGmxceo2hWsqtKwgTM3u/bTZQASJjC
	 30EBn3aiOe3SrVua0q8BuBpL7CKZRbnz+LeXJW5MlK58uQXCuWfG2A+gq1Yz2y7DOK10m
	 YHGDkkd2qGFzKvoipbV8DoWFKW8dDD78CjQI9UM9Ds1CJ5OOYPFyyRohHNvX7hrWcDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FqFqvqnr;
	arc=none smtp.remote-ip=91.218.175.147
Received: from mta0.migadu.com (out-147.mta0.migadu.com [91.218.175.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7321606A31D
	for <rcu@vger.kernel.org>; Mon,  7 Dec 2026 22:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7321606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FqFqvqnr
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lkVfoKpOsk2ULi2WMjkRAoYOh5l6tL+0QwiXbiW/LWA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796681763; v=1; x=1797286563;
 b=FqFqvqnrR83ADJavxDrWbz9/H5s2tBjvfKo/i1ql18xuXhsC5TNh8995oONbEmVMPDynzMGb
 /wYVldViPwxUj/9SL0RE1lNoxyEQMvlz/7OIpSCDRCD3sNsiSTC4tNhpXlcZCBwGHM930ntgNB6
 qrrDBUfFMlsmpBGHN8/PoHv0=
X-Envelope-To: rcu@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a4c70f3a2ee9d18c;
	Mon, 07 Dec 2026 22:16:03 +0000
X-Mizu-Trace-ID: a4c70f3a2ee9d18c
X-Migadu-Flow: FLOW_OUT
Date: Mon, 07 Dec 2026 22:15:58 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: paulmck@kernel.org, "Paul E. McKenney" <paulmck@kernel.org>
CC: Frederic Weisbecker <frederic@kernel.org>,
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
 Joel Fernandes <joelagnelf@nvidia.com>,
 Josh Triplett <josh@joshtriplett.org>, Boqun Feng <boqun@kernel.org>,
 Uladzislau Rezki <urezki@gmail.com>, Steven Rostedt <rostedt@goodmis.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Lai Jiangshan <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>,
 rcu@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rcu: simplify rcu_sr_normal_gp_init()
In-Reply-To: <e2d6cd87-f8f6-4fed-9f7c-06c3455da9eb@paulmck-laptop>
References: <20261202164928.327410-1-bradley.morgan@linux.dev> <e2d6cd87-f8f6-4fed-9f7c-06c3455da9eb@paulmck-laptop>
Message-ID: <F6367CF5-6DAD-4BEE-BBAB-7FA9B283A555@linux.dev>
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 7 December 2026 19:50:01 GMT, "Paul E. McKenney" <paulmck@kernel.org>
wrote:
>On Wed, Dec 02, 2026 at 04:49:28PM +0000, Bradley Morgan wrote:
>> rcu_sr_normal_gp_init() has a start_new_poll variable that is always
>> false on the first return, is set to true only when
>> rcu_sr_get_wait_head() fails, and is false again at the end. The
>> variable buys nothing, so return the constants directly.
>> 
>> Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
>
>Good simplification, but this change loses the hint as to what the
>return value from rcu_sr_normal_gp_init() means.  I added a sentence to
>the header comment as shown in the updated patch below.  Does that work
>for you?

that's perfect Paul. I'm happy with that.

>
>							Thanx, Paul
>
>------------------------------------------------------------------------
>
>commit bd3077e798e3587ef9aa91c6d8122ca2f0e08064
>Author: Bradley Morgan <bradley.morgan@linux.dev>
>Date:   Wed Dec 2 16:49:28 2026 +0000
>
>    rcu: simplify rcu_sr_normal_gp_init()
>    
>    rcu_sr_normal_gp_init() has a start_new_poll variable that is always
>    false on the first return, is set to true only when
>    rcu_sr_get_wait_head() fails, and is false again at the end. The
>    variable buys nothing, so return the constants directly.
>    
>    Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
>    Signed-off-by: Paul E. McKenney <paulmck@kernel.org>
>
>diff --git a/kernel/rcu/tree.c b/kernel/rcu/tree.c
>index 35bfaea4ca953..defcd435ba36f 100644
>--- a/kernel/rcu/tree.c
>+++ b/kernel/rcu/tree.c
>@@ -1770,23 +1770,22 @@ static void rcu_sr_normal_gp_cleanup(void)
> }
> 
> /*
>- * Helper function for rcu_gp_init().
>+ * Helper function for rcu_gp_init().  Returns true if a new polled
>+ * grace period should be started.
>  */
> static bool rcu_sr_normal_gp_init(void)
> {
> 	struct llist_node *first;
> 	struct llist_node *wait_head;
>-	bool start_new_poll = false;
> 
> 	first = READ_ONCE(rcu_state.srs_next.first);
> 	if (!first || rcu_sr_is_wait_head(first))
>-		return start_new_poll;
>+		return false;
> 
> 	wait_head = rcu_sr_get_wait_head();
> 	if (!wait_head) {
> 		// Kick another GP to retry.
>-		start_new_poll = true;
>-		return start_new_poll;
>+		return true;
> 	}
> 
> 	/* Inject a wait-dummy-node. */
>@@ -1801,7 +1800,7 @@ static bool rcu_sr_normal_gp_init(void)
> 	rcu_state.srs_wait_tail = wait_head;
> 	ASSERT_EXCLUSIVE_WRITER(rcu_state.srs_wait_tail);
> 
>-	return start_new_poll;
>+	return false;
> }
> 
> static void rcu_sr_normal_add_req(struct rcu_synchronize *rs)
>

--- Thanks!
