Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150662;
	b=ElojBmdxv4aCyFucSewDnX61qBhwU+QGqzLKJcp6jDTYo33jhlGt7yXSJPZZ+6r+bcEO
	 EIOtkzFDSpqCMcXaio97+CjS4hOy2GrpQs1l3qtvhuZODPyyV4CKq3nlUl7E1sdKybz2Y
	 hO0mzFMUGSce30FjRc4c21aMJPOfPrHH/6+apR8Vw1fOkY4ovI1l+XL8CWOGCrf36qe9J
	 z89c55RMmjZn2qIjMYqdz8Tw3yFLQIWy0V3L9iXSqnRZ/x+xrOcrjUkL9Haoq+i4iBYZA
	 2rx6FpwP6pqU0CiaP+JwLvHV0gDh0v7Oai/H5107WD0pqeiudmPSprfwxeslMtU+6uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150662;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=cyrOVAK7gTOcg+0MyM0hukP83HAL/jNG2CvJwI0G074=;
	b=ak/9fuoN6wPAlVw8FU8iBefNC7mhwg6VgVCDe5rg//ultxQdp1k0J9KWHFWanhw0HVtG
	 1U/jVc3Rxs5Pr2iXTobO1OzcuC/u6g3lBcBXSx1z74RlWEXuUgnzB2J45S7phfTnvs4W5
	 MrEVeXwPP0+b1iAqEqe1fNBDW8/mhVNcII5ExqGCzBA7dilRud8mWRrS3NZxlqShNWu/O
	 efhKLgMMHHd/5fgFppxIqGckTw/xFtMZYEBQw5BvWKXmRMlApjx/pHGabLLVbJgGuxflF
	 ev6o9sv53186V6jKQxUd1lQsDWVsaNag9LeFEoXTdiGVJVJCspUYkklhOy7Vl6qAMJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ht94oKkP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 027E5606A31A;
	Tue,  1 Dec 2026 18:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ht94oKkP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93A441F000C1;
	Tue,  1 Dec 2026 18:44:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796150661;
	bh=cyrOVAK7gTOcg+0MyM0hukP83HAL/jNG2CvJwI0G074=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=Ht94oKkP6RpoPLwkmITeakAb1F0ElAiTmS02rQLYMpjYSOiPeICcmueHVUJCQncDB
	 0xwzceYABy7iEItE5G2ZR3sMgRYhPryYU4pKptoNyMmBUcdoAaAc8q10evApgXtncO
	 pQVfJgr5xWWz9Ib9JDWRncj9DtmtcxfPWQOtwSoVAOakKBzoXfbXbYdHh2MZi/Gsj8
	 dol87imNs9XLxFZnGQe+QWfNOSxRfaqcpDJ97HQNPNDbZgzu86AMRnSRMSN5ioQhxd
	 PmOuP70818elAfeSdHo+U754udzvG6bysA94o7VpjDODcApNtpEPQfEGo9v7fOaZtB
	 mZ0IMnX5LsfGg==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 52B1ACE0D08; Tue,  1 Dec 2026 10:44:21 -0800 (PST)
Date: Tue, 1 Dec 2026 10:44:21 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Joel Fernandes <joelagnelf@nvidia.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
	Sechang Lim <rhkrqnwk98@gmail.com>,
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
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] rcu: Mark rcu_read_unlock_special() notrace
Message-ID: <b5aff2f3-95a6-4853-bc70-7edb47a8397b@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261128061955.174288-1-rhkrqnwk98@gmail.com>
 <DN710OLH9HHX.1ZTIKOGZ6L7LG@gmail.com>
 <e972958d-0c90-4449-8c77-abd1820cdbcb@paulmck-laptop>
 <8c89b039-e8ed-4b7b-8cfa-8a4d330b28a5@nvidia.com>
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
In-Reply-To: <8c89b039-e8ed-4b7b-8cfa-8a4d330b28a5@nvidia.com>

On Mon, Nov 30, 2026 at 12:21:39PM -0500, Joel Fernandes wrote:
> 
> 
> On 11/30/2026 12:18 PM, Paul E. McKenney wrote:
> > On Sat, Nov 28, 2026 at 05:39:48PM +0000, Alexei Starovoitov wrote:
> >> On Fri, Nov 27, 2026 at 10:19 PM Sechang Lim <rhkrqnwk98@gmail.com> wrote:
> >>> Mark rcu_read_unlock_special() notrace. rcu_unlock_needs_exp_handling()
> >>> also runs with .s set, so mark it notrace too.
> >>
> >> Paul, Joel,
> >> pls take it via rcu tree.
> >>
> >> Acked-by: Alexei Starovoitov <ast@kernel.org>
> > 
> > I am getting a bit worried about the increasing fraction of RCU functions
> > that cannot be traced, but:
> > 
> > Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
> > 
> > Joel, are you comfortable taking this one, or would you prefer deferring
> > it to the following merge window?
> With the above tags, I am comfortable with it for 7.5 so I'll apply it, thanks!
> 
> I am planning to push (other recent patches, not this one) to rcu/dev branch in
> RCU tree, but this one can go in my almost frozen 7.5 tree :)

Very good, and thank you!

							Thanx, Paul
