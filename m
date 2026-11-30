Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059081;
	b=v8/XUr0mHENad4JGTioKhDz7Lk6Mj4pwnW7nMPS8qJlFRNaudrpa0I7GDfIBhA282W9B
	 SgOTDkV+Zdw8l+V2AE71M1ixgx2NT1wEhFCGgCx37Q1/3QKH/rBzdBhNU8xx+5zxI/K9c
	 qP0AyMp9HGBYz9t9TX1Im76gjeKA8DSUytq88ywIYSIjBNQCtYJ0BqGkK0h+DkjW5iKau
	 PBmUrwK6+lp9pNAYdbNbmeEORPrqfrMDM2/LIetLDGyMs2aqovRN6KsxhKsTDJ5IokC9c
	 x7vGvpYEkFZAv5fxYDcPkKfthVOzevLwG8b5gZf2INcQuLa4cMCMUuBxzO+yNyZC/9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059081;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=nGl/Tju1k6dRlTFk/ugpNzPv76aLvvMOHtRI4PfH2zc=;
	b=pU+3kKxAkwXrAEyyu8N163+0j/WlhvON1iQpe1/lLG3Ux3yTmWyDuT8oW2cSkpq96CU2
	 9vDM+SJP8KJ2fi40BGiIARg0Irju/eNgJWTvMlNEnPabYta9oaGBkaXtmfj+PyQ4PwGfM
	 Q0zTRcaAdWn6CtzJJTuzlMS74Cej8VbkMgCbGqCsMBAHK4etSkTvzyxQbmTwvJ8lavxLh
	 QxmDnNvfXxJUE5nGFlqik3IhctrO7JZdgw2voqG6uHL1kkEj/XO0CCi8jT9rkqTxzvzSP
	 XBBugYnCVrXvB7cxm9nThUxHwhwsE0TigUB6ocWFPtcYtiqgvUeNQC8Io8kqyaPE5fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isAyiN+2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 847EF606A320;
	Mon, 30 Nov 2026 17:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isAyiN+2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6A721F000C1;
	Mon, 30 Nov 2026 17:18:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796059081;
	bh=nGl/Tju1k6dRlTFk/ugpNzPv76aLvvMOHtRI4PfH2zc=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=isAyiN+2RoD6+CdloRDbAE4mB4PzNTAf7R706+h3fKG9bHxqoMYq71YcfaxE2w2ki
	 OmJk1/SO8FWyukca2b4hwO7u0GF/+VUN9mTHvOQYHXzNQexnzwQNfGODsIY4wjcnd8
	 np2vGZ++i5j7tL/Fr+uv7wJKrojDIq3RSAsvX2XnNgsCUrB4qI5oIs+/xeWYDO6qaX
	 QXgFOnaNwH/5oVRr4n1lvtufehoPcmF/K7dqlAOKP8mlHBGHrxG26FGnoeIVtrGvGi
	 G5ha4elHBBK6OaesL41zeMdtXuRhNskIDrq7r+znWWyq+AH/nQeDjWuqadbtXP2ezj
	 m9FvQRgW/A/Zw==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id ADCDCCE1678; Mon, 30 Nov 2026 09:18:00 -0800 (PST)
Date: Mon, 30 Nov 2026 09:18:00 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Sechang Lim <rhkrqnwk98@gmail.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <jfern@kernel.org>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>,
	Bradley Morgan <bradley.morgan@linux.dev>, rcu@vger.kernel.org,
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
	Joel Fernandes <joelagnelf@nvidia.com>
Subject: Re: [PATCH v4] rcu: Mark rcu_read_unlock_special() notrace
Message-ID: <e972958d-0c90-4449-8c77-abd1820cdbcb@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261128061955.174288-1-rhkrqnwk98@gmail.com>
 <DN710OLH9HHX.1ZTIKOGZ6L7LG@gmail.com>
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
In-Reply-To: <DN710OLH9HHX.1ZTIKOGZ6L7LG@gmail.com>

On Sat, Nov 28, 2026 at 05:39:48PM +0000, Alexei Starovoitov wrote:
> On Fri, Nov 27, 2026 at 10:19 PM Sechang Lim <rhkrqnwk98@gmail.com> wrote:
> > Mark rcu_read_unlock_special() notrace. rcu_unlock_needs_exp_handling()
> > also runs with .s set, so mark it notrace too.
> 
> Paul, Joel,
> pls take it via rcu tree.
> 
> Acked-by: Alexei Starovoitov <ast@kernel.org>

I am getting a bit worried about the increasing fraction of RCU functions
that cannot be traced, but:

Reviewed-by: Paul E. McKenney <paulmck@kernel.org>

Joel, are you comfortable taking this one, or would you prefer deferring
it to the following merge window?

							Thanx, Paul
