Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673002;
	b=HUUH+6T6BP7g+nkOgyEzgiEK9XagNayrAfVrmUt9yPvYLFhqUvucFGNPHetXiSNmxytD
	 LNGAXBLLKOyqXgDU2HErhk63YZDl0QROjCa/s+XaAP70fHIl5Iz2iz9AFYydBuOXVC4c4
	 nUwJMetj7XAu1vW6ZqljLUwk1cmQlUwzkIGGcHXsKP8O3twUgagTRjwz8qdGl9fwuN8GT
	 Qc4f+rmMXOT3mO6oWAvv6kktDfi5F9+/PNFzvWLs3HulxFFfZe78VHgzY/P/BPdeDUBIU
	 H+JEoZMrocFqVPOXU2NDiM9cbGddjKXRoDTT/Ux9JKrmAoIGqkCgSYkmd9gE/kSBoqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673002;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=sTbKvivl6gD6rczFrBHhu9E5K1DMKjbE+TX5wackh/E=;
	b=xMDq2t/PGU9v1tJFxq+/SZvwxX0HYiihpiZDQNUJWXyCeJ+NoWI1ldDz3zrMFSqBG80a
	 GY/xAW6PEEkDR+HtXRJEd7yFEDTAFmWT+OXo9J/UlQUpHptKnh7S56sfNPA3FJur4/MTM
	 lfQZlJ/n2s3E4z14ogECtGzTfLeBsnBkSh3LFPrSM5jP6/61HsfTWdygn5hcHqBa9eUMY
	 NH1FHdSm8f85rEQZFj32C6fxW0Gd58LCh0Cu7BIZcdaFchSmLk9GCtgGt0uqjz6nY/Fb7
	 lAHbse4okkgEsFHCsjEs1L2IqXESn3OMZrKtYnEeGdvAl4/D0YCF3XnQpSown+a7b9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZcfIbDHq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA7C606A31C;
	Mon,  7 Dec 2026 19:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZcfIbDHq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D75261F00936;
	Mon,  7 Dec 2026 19:50:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673001;
	bh=sTbKvivl6gD6rczFrBHhu9E5K1DMKjbE+TX5wackh/E=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=ZcfIbDHq3uwoJyrr2mS0KWiCAD1+oJk8u52rmJaqPmJ9BFZ+kD4pLpgWi2ruJKoP4
	 vYXAhXpqa089DVmg+OWzRDNtib8IOaqHYjczrK1XiZwGgUy909Ig80Zg/pXIuTNnjV
	 fpuIWqelyAKwgeedjeOOHIpbSt3bHGFJ7sbnEf7XqS0AE4KJHBujxvnhzl8pM3EaWE
	 vvxfXIucRPuLk1DrJZ28QQj3lKqV6YsK9LdrGaTNx2KgMGWWFpSF5uNLTebaRFlQFX
	 v/ff6HjneA7Ygw8jgJGymIEHCcxb1LJ/8x/u48v4uXQDMQDlsIih770L6nhI9Hf5pc
	 uB/odAJyGo/8Q==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 77FA3CE08D3; Mon,  7 Dec 2026 11:50:01 -0800 (PST)
Date: Mon, 7 Dec 2026 11:50:01 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>, rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rcu: simplify rcu_sr_normal_gp_init()
Message-ID: <e2d6cd87-f8f6-4fed-9f7c-06c3455da9eb@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261202164928.327410-1-bradley.morgan@linux.dev>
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
In-Reply-To: <20261202164928.327410-1-bradley.morgan@linux.dev>

On Wed, Dec 02, 2026 at 04:49:28PM +0000, Bradley Morgan wrote:
> rcu_sr_normal_gp_init() has a start_new_poll variable that is always
> false on the first return, is set to true only when
> rcu_sr_get_wait_head() fails, and is false again at the end. The
> variable buys nothing, so return the constants directly.
> 
> Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>

Good simplification, but this change loses the hint as to what the
return value from rcu_sr_normal_gp_init() means.  I added a sentence to
the header comment as shown in the updated patch below.  Does that work
for you?

							Thanx, Paul

------------------------------------------------------------------------

commit bd3077e798e3587ef9aa91c6d8122ca2f0e08064
Author: Bradley Morgan <bradley.morgan@linux.dev>
Date:   Wed Dec 2 16:49:28 2026 +0000

    rcu: simplify rcu_sr_normal_gp_init()
    
    rcu_sr_normal_gp_init() has a start_new_poll variable that is always
    false on the first return, is set to true only when
    rcu_sr_get_wait_head() fails, and is false again at the end. The
    variable buys nothing, so return the constants directly.
    
    Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
    Signed-off-by: Paul E. McKenney <paulmck@kernel.org>

diff --git a/kernel/rcu/tree.c b/kernel/rcu/tree.c
index 35bfaea4ca953..defcd435ba36f 100644
--- a/kernel/rcu/tree.c
+++ b/kernel/rcu/tree.c
@@ -1770,23 +1770,22 @@ static void rcu_sr_normal_gp_cleanup(void)
 }
 
 /*
- * Helper function for rcu_gp_init().
+ * Helper function for rcu_gp_init().  Returns true if a new polled
+ * grace period should be started.
  */
 static bool rcu_sr_normal_gp_init(void)
 {
 	struct llist_node *first;
 	struct llist_node *wait_head;
-	bool start_new_poll = false;
 
 	first = READ_ONCE(rcu_state.srs_next.first);
 	if (!first || rcu_sr_is_wait_head(first))
-		return start_new_poll;
+		return false;
 
 	wait_head = rcu_sr_get_wait_head();
 	if (!wait_head) {
 		// Kick another GP to retry.
-		start_new_poll = true;
-		return start_new_poll;
+		return true;
 	}
 
 	/* Inject a wait-dummy-node. */
@@ -1801,7 +1800,7 @@ static bool rcu_sr_normal_gp_init(void)
 	rcu_state.srs_wait_tail = wait_head;
 	ASSERT_EXCLUSIVE_WRITER(rcu_state.srs_wait_tail);
 
-	return start_new_poll;
+	return false;
 }
 
 static void rcu_sr_normal_add_req(struct rcu_synchronize *rs)
