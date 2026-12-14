Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221018;
	b=VOG9HrWHMce4O4oltFxve8UgkktHEnMd2adp5UFKN0aISPfA8B/XBx7PNh5r/z0XfcJC
	 WBkAO7ybtu1yfTe9GzInSHmJIqwprmRGqsvAliD0aWpCYxiEN0fia/B4LimHQ0tGYCr2T
	 r84eBoG3bEy5U6+x3wZaQNe93xq3mVrhHzsEh+TlL5Z8IJGtjGVoVIY0vsK80y5w+shlF
	 2OmcJqYFUtLYe9BxadwQZ0rQ9t8It69m/wAk6nsPAAGEw+I/ivxgvjQ9ceprDfz2ugfJt
	 OQUJ1WHlHW3rE7tgnEBSKtiQFV8/kcUzVv+ukVvBIK0OT0Z0SH3d05CfIdKkQZcT+EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221018;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=sLPV/VTzuXcRb32P+C14O0DzC9tySSW0sulo9GbtuW4=;
	b=o8Wg++xokv7UUr0dym/lY9y2BGZ1Kbsr6ZjXIORhPlWSqTLsDBhBMYPz2PbaQgXmOH7I
	 4F/0A837wWeSjD1lxKZ3SucOjj5sgo0uAhgRqrqSgzZI1msFC2TbKhUoLBhr/1xhj67jo
	 YoYJLknrOMdIWQXIy3aJSm9PzRV6vsqUTyCNHsV3jDnW5iMcwRVaa5+FPdjj6BUAvbr6E
	 VNWsVgeEmxke8W3pUQ1F5dsfnirYTK5aef7bcrUTmnkVfekTYeG5SQF3fM+kGBkLsiY+h
	 1wkFLjaMI26f4JVNP9U9tPsBvCkeJqwAxx/TJECuRqHVIz5A2HQQCTa/KWs/y4heomw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J74BnA2m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D74A3606A31D;
	Mon, 14 Dec 2026 04:03:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J74BnA2m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A3DB1F00936;
	Mon, 14 Dec 2026 04:03:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797221018;
	bh=sLPV/VTzuXcRb32P+C14O0DzC9tySSW0sulo9GbtuW4=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=J74BnA2mfoBzKSZ+bGU0fH2KHXGwMWI8rHGs/2bTul9l361JCY908e575CYAiHjtD
	 H3kEHCEalcyE8z82YKJ2PREzdcy02G5ZrLc4oU5ZudI7nedoGNhDbCRJjNc3bXyecV
	 gYVTLePe576eixfob1YruBIb+zZ7dhSB7B+NARVPsPmVgTNLAP4tQSWabKztq3wpGz
	 O4QUvheLwzNUTNnwXYLv61qEtU+VqfIQiGYXYbP1y6o2aJP6pOZ2Lc6csoeHwUxvrZ
	 TAdEyfD0j7u9XW0S94xJEunnhVbX1Bl0xqRGce9hsN3YlT6KsV3apupNRO+gcfyWWL
	 wg/6shqOfVuzw==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 179AFCE08E8; Sun, 13 Dec 2026 20:03:38 -0800 (PST)
Date: Sun, 13 Dec 2026 20:03:38 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Zqiang <qiang.zhang@linux.dev>
Cc: frederic@kernel.org, neeraj.upadhyay@kernel.org, jfern@kernel.org,
	boqun@kernel.org, rcu@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rcutorture: Remove redundant fwd_prog_tasks NULL check
 in cleanup
Message-ID: <ad23fc67-ff7b-4dea-9e8c-94b2d8bcf55a@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261211152302.140098-1-qiang.zhang@linux.dev>
 <88e4e3c1-1e87-4187-b941-d74de80569a8@paulmck-laptop>
 <b4b16194aff074a5f99f2eef42f572babe486111@linux.dev>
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
In-Reply-To: <b4b16194aff074a5f99f2eef42f572babe486111@linux.dev>

On Sat, Dec 12, 2026 at 01:48:39AM +0000, Zqiang wrote:
> > 
> > On Fri, Dec 11, 2026 at 11:23:02PM +0800, Zqiang wrote:
> > 
> > > 
> > > The rcu_torture_fwd_prog_cleanup() checks "!rcu_fwds || !fwd_prog_tasks"
> > >  before stopping the forward-progress kthreads. however, the
> > >  forward-progress initialization assigns rcu_fwds only after both
> > >  rfp and fwd_prog_tasks have been successfully allocated, if either
> > >  allocation fails, fwd_progress is reset to 0 and rcu_fwds is not
> > >  published. therefore, whenever rcu_fwds is non-NULL, the fwd_prog_tasks
> > >  must also be non-NULL.
> > >  
> > >  This commit therefore remove fwd_prog_tasks NULL check.
> > >  
> > >  Signed-off-by: Zqiang <qiang.zhang@linux.dev>
> > > 
> > This added overhead only happens once per run of a stress test, far from
> > anything resembling a fastpath. Might it be better to retain the extra
> > test in order to be more robust with respect to possible future changes
> > to the initialization code?
> 
> Ok, got it. I only made this modification from a logical perspective ;-) .

No objections to logic!  But the objective universe sometimes chooses
to behave in an illogical manner, so we always need to be ready.  ;-)

							Thanx, Paul

> Thanks
> Zqiang
> 
> > 
> >  Thanx, Paul
> > 
> > > 
> > > ---
> > >  kernel/rcu/rcutorture.c | 2 +-
> > >  1 file changed, 1 insertion(+), 1 deletion(-)
> > >  
> > >  diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> > >  index d56f168e7faa..40d164aaac83 100644
> > >  --- a/kernel/rcu/rcutorture.c
> > >  +++ b/kernel/rcu/rcutorture.c
> > >  @@ -4297,7 +4297,7 @@ static void rcu_torture_fwd_prog_cleanup(void)
> > >  int i;
> > >  struct rcu_fwd *rfp;
> > >  
> > >  - if (!rcu_fwds || !fwd_prog_tasks)
> > >  + if (!rcu_fwds)
> > >  return;
> > >  for (i = 0; i < fwd_progress; i++)
> > >  torture_stop_kthread(rcu_torture_fwd_prog, fwd_prog_tasks[i]);
> > >  -- 
> > >  2.48.1
> > >
> >
