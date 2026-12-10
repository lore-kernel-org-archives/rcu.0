Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924277;
	b=niWMMavfsNT5q4VwP7zndDhcyezQyt4YOlCHJmz5+wDJ1Bc4G69QioDvep22P6z56jdn
	 ogMrUnlJ3ukSXWwjSQE/GUuX+B8KDROabgiD4H928x3+O0U46WjQKU1cgJ+2kRPEDfmkH
	 VzgSo5mtMy6TrOYegrlUJ0fig1+VM111/Yij/ZUZbSKlXLqC9rBwERofmg+6M3/QhpT1+
	 Qd9YVJ5hmleVI2w0OxLgnIypnoEOb2j0TtBgKRT3lzL2Kroff60WtduAiAcXRP63cAxIU
	 OQVV+832hpp+ww8ccwbepiiGAFXhHaaa3IukutpR7a8XTXYQ15hLghuhKo9W5WxPM6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924277;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=0ci2BxP+Aq/0I7R0aDeeuSxXDsq8h1vDlnzSUeNqNtU=;
	b=ikpNDmOVqTFe9JGni9y4tfXkfbJtunURVwWfM7h7VADZkgL8UCevOslFk4szfLJenI4B
	 pJPqbfCiLJMy6uQkcJl6J5KTfRKv28qBKPi6BYz/zS8vhbDjUGbSSmvSQl2l6JA1PGN0V
	 h+AlE8YZNvFIOKAAC8sGS7zd2zsrQ/M1CIzA25aGHjqgHTZUD3RCzsziHt5675R41LYxt
	 HktcGGeAsiHmaZMby1ameMW8QgXbyQJ25QdjHIt2+mpPtXiVr5lrsCPCo/qT63Ev1ENO0
	 bMy/ixbVQLFQDyXzqa3cbHXOAnveszOWHmuzKUTYRUPJjohhG2kTH2r2nX0nlHTo91w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ECVXg868;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2939606A31D
	for <rcu@vger.kernel.org>; Thu, 10 Dec 2026 17:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2939606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ECVXg868
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796924276;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0ci2BxP+Aq/0I7R0aDeeuSxXDsq8h1vDlnzSUeNqNtU=;
	b=ECVXg868NtkHIUhXC49i5R1B1I/EFjDKvMxXFvvgvoQxwDeLd/q+q+n8hye1hR3l9K3AWN
	m84T0F5OzcupFw/ixFUrFXdycTfSbcBb9pCCCZYA1srUDziI+G57I5KWOICvWFkF/d8ZQy
	I/6GBW2z75c1S0s1v1gUw9ZHE8KtVYA=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-299-Idgb-bVgPhGDzqev0z4kzQ-1; Thu,
 10 Dec 2026 17:37:49 +0000
X-MC-Unique: Idgb-bVgPhGDzqev0z4kzQ-1
X-Mimecast-MFC-AGG-ID: Idgb-bVgPhGDzqev0z4kzQ_1796924268
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E55E6189AFEE;
	Thu, 10 Dec 2026 17:37:47 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id B7F813001D02;
	Thu, 10 Dec 2026 17:37:45 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Thu, 10 Dec 2026 18:37:47 +0100 (CET)
Date: Thu, 10 Dec 2026 18:37:44 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Tejun Heo <tj@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>,
	Nickolai Zeldovich <nickolai@csail.mit.edu>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, rcu@vger.kernel.org
Subject: Re: [PATCH 2/3] change next_thread() to use
 list_next_entry_circular_rcu()
Message-ID: <axrjaCkhJNwZWXut@redhat.com>
References: <axlw_LXTGRZynZLK@redhat.com>
 <axlxEDtIlsvFOxc9@redhat.com>
 <c6650a47a4bed12425122cdee7b76a49@kernel.org>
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
In-Reply-To: <c6650a47a4bed12425122cdee7b76a49@kernel.org>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

On 12/09, Tejun Heo wrote:
>
> On Wed, Dec 09, 2026 at 04:17:36PM +0100, Oleg Nesterov wrote:
> > next_thread(p) assumes that p->group_leader is always the first entry
> > on signal->thread_head. However, unless same_thread_group(current, p),
> > this is not true during mt-exec. Thus, even with sighand->siglock held,
> > while_each_thread()/for_other_threads() can loop forever: see commit
> > bcf94025ade6 ("signal: fix lockup in complete_signal() racing with mt exec").
> >
> > The only problem is that list_next_entry_circular_rcu() expects
> > ->thread_head to be non-empty, and as Nickolai Zeldovich pointed out,
> > this is not necessarily true in the cgroup code if "leader" is already
> > reaped. Change cgroup.c to use for_each_thread().
> >
> > TODO: update the comments above while_each_thread/for_other_threads.
> > The former now has a single user, and should probably be killed.
> >
> > Signed-off-by: Oleg Nesterov <oleg@redhat.com>
>
> For the cgroup part,
>
> Acked-by: Tejun Heo <tj@kernel.org>
>
> How do you want to route this? The cgroup changes don't depend on the rest,
> so I can take them through the cgroup tree if that's easier.

Thanks Tejun! Christian, will you agree?

Oleg.

