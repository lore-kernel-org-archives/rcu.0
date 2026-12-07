Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682181;
	b=EwD7vJ7y/zVXq8niccMYZwbzldzwDZpyWe8xppU8vP54CQ+OH5jsX4P2zMqMHHpceAVZ
	 l4kE0OZnlQL5imHjW7yUWj/EO/Hs90XaAUUwyx0/VvgSbyygso8819ZXhYkTWF3VEHg/l
	 lxfXZQBiZvmIV1XjzUlVZ7Hc9XUEkkNt2Wz6M1piSAOdCXS0d0R3qNdbPoCaxggD/zLOY
	 coGuv0YUivWqyp1eY/IwZFNOsjjya5FFC69UNpD7tspM20FWSi7GwPJq73Qg6G0c28+3i
	 sokdJSuNZNfzQb62K+8jWnD5uyWcsqxGi4OhuMOjrfNYOiIHNXAaclGrVEJI1CMGc8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682181;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=TtUyLcwUPjQNK5Q6g9czFtqcFgjLbgXcj343Oq0lziE=;
	b=WZHWT8rh+ELOFinwXEgkUcA8hdTwMs/h/ZbRYkU/D/KdZyQfPI0fWVTJtCvrBoROMDEa
	 lxyDhYi3FkUynopQizWYJt0ARE8d1ddf1dMg1HspOC0P/lhR+pExBHniOij85CtRD298S
	 ipPI/0Tb6S14pMeLjaLDZWDaHBszBx5mfA1Oo0BDmaK0EnYxcB69FiPVRp/5qH1n/eW+0
	 mWL3MlMGrRmMlHt3f9JCbM39s3dooHhZ6ka/XGKzKBitYVGIH116X+f9wGCR2bieIx9gH
	 hl2igFSleO93nEDuGfCqCUmJWvhyRVS3JEv+pEvobR8yKoKnjR4sFyTfbITl4iiDAjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nSALM8mB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD04F606A6A9;
	Mon,  7 Dec 2026 22:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nSALM8mB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DA521F00936;
	Mon,  7 Dec 2026 22:23:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796682181;
	bh=TtUyLcwUPjQNK5Q6g9czFtqcFgjLbgXcj343Oq0lziE=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=nSALM8mBOTfJiJW74ykYEUw3QYEg9Sg6Wd3tNbrwus4/AdeETdaxhUaEO0SIApnlk
	 oqkb4rXFzBbBoaV9xKvWcgPJ2g9Wl2Us4LYw3h6HS2tbStVAM0aQTmgt0eOax+OxKa
	 M7JuYLNQeZNv7C/zkZeHQGiBdvz2ViSgydZSIgvdX+R9+COEVkJAjyh3TwvAWqE96r
	 ZaZtSIBgEfhX1698hY4EpLa78iFDjP9jif/oQp0DxCzTdNt4+yCnj5Z/+RjR/3nH8W
	 OwoumjdhPTA1+F2TvJvOH0hmR6EP8pbb6TgEVPWOL0TZAAmYDXEecLYFyMGgwVYMfx
	 ERzdZ0I1UKKaA==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 107FDCE0812; Mon,  7 Dec 2026 14:23:01 -0800 (PST)
Date: Mon, 7 Dec 2026 14:23:01 -0800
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
Message-ID: <20aabf8d-753b-47d8-ac6f-5668f83da76c@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261202164928.327410-1-bradley.morgan@linux.dev>
 <e2d6cd87-f8f6-4fed-9f7c-06c3455da9eb@paulmck-laptop>
 <F6367CF5-6DAD-4BEE-BBAB-7FA9B283A555@linux.dev>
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
In-Reply-To: <F6367CF5-6DAD-4BEE-BBAB-7FA9B283A555@linux.dev>

On Mon, Dec 07, 2026 at 10:15:58PM +0000, Bradley Morgan wrote:
> On 7 December 2026 19:50:01 GMT, "Paul E. McKenney" <paulmck@kernel.org>
> wrote:
> >On Wed, Dec 02, 2026 at 04:49:28PM +0000, Bradley Morgan wrote:
> >> rcu_sr_normal_gp_init() has a start_new_poll variable that is always
> >> false on the first return, is set to true only when
> >> rcu_sr_get_wait_head() fails, and is false again at the end. The
> >> variable buys nothing, so return the constants directly.
> >> 
> >> Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
> >
> >Good simplification, but this change loses the hint as to what the
> >return value from rcu_sr_normal_gp_init() means.  I added a sentence to
> >the header comment as shown in the updated patch below.  Does that work
> >for you?
> 
> that's perfect Paul. I'm happy with that.

Very well, then:

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>

Over to Joel and Boqun.

							Thanx, Paul

> >------------------------------------------------------------------------
> >
> >commit bd3077e798e3587ef9aa91c6d8122ca2f0e08064
> >Author: Bradley Morgan <bradley.morgan@linux.dev>
> >Date:   Wed Dec 2 16:49:28 2026 +0000
> >
> >    rcu: simplify rcu_sr_normal_gp_init()
> >    
> >    rcu_sr_normal_gp_init() has a start_new_poll variable that is always
> >    false on the first return, is set to true only when
> >    rcu_sr_get_wait_head() fails, and is false again at the end. The
> >    variable buys nothing, so return the constants directly.
> >    
> >    Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
> >    Signed-off-by: Paul E. McKenney <paulmck@kernel.org>
> >
> >diff --git a/kernel/rcu/tree.c b/kernel/rcu/tree.c
> >index 35bfaea4ca953..defcd435ba36f 100644
> >--- a/kernel/rcu/tree.c
> >+++ b/kernel/rcu/tree.c
> >@@ -1770,23 +1770,22 @@ static void rcu_sr_normal_gp_cleanup(void)
> > }
> > 
> > /*
> >- * Helper function for rcu_gp_init().
> >+ * Helper function for rcu_gp_init().  Returns true if a new polled
> >+ * grace period should be started.
> >  */
> > static bool rcu_sr_normal_gp_init(void)
> > {
> > 	struct llist_node *first;
> > 	struct llist_node *wait_head;
> >-	bool start_new_poll = false;
> > 
> > 	first = READ_ONCE(rcu_state.srs_next.first);
> > 	if (!first || rcu_sr_is_wait_head(first))
> >-		return start_new_poll;
> >+		return false;
> > 
> > 	wait_head = rcu_sr_get_wait_head();
> > 	if (!wait_head) {
> > 		// Kick another GP to retry.
> >-		start_new_poll = true;
> >-		return start_new_poll;
> >+		return true;
> > 	}
> > 
> > 	/* Inject a wait-dummy-node. */
> >@@ -1801,7 +1800,7 @@ static bool rcu_sr_normal_gp_init(void)
> > 	rcu_state.srs_wait_tail = wait_head;
> > 	ASSERT_EXCLUSIVE_WRITER(rcu_state.srs_wait_tail);
> > 
> >-	return start_new_poll;
> >+	return false;
> > }
> > 
> > static void rcu_sr_normal_add_req(struct rcu_synchronize *rs)
> >
> 
> --- Thanks!
