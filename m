Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842129;
	b=ENco8iE2pJ94OWqAYqHXJDSScRwsaaXiZjEel2cVU4kTGKc0e+Vk9ftCct4sbZn7/5wz
	 1kvuoE1RI+3d1C5I2ekpjOn/uunh3i+sgQQutctUZjnCFT4OjK/9zXnYuIVe1W9CwW0cN
	 PL6Uxd9hV+26XDsoIH4A5wBQ7RdaUsAjvZVhrSwMnsX9PjrgLO1QoCkVZvqDuI3MESYUx
	 thYl0/ZMln4OnYFX6J+4VS0QkvrBlZ8lmib7DQj26fojWkI6TXn+e4zI91nsJ2mNORKh6
	 vXW3Z8QMFd7GNWwTYzYgcNN/nvaDXKJkda4zA1D9KYzbkv5GTUzZa78L3vBlF6lZPuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842129;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=M67lfgGl2Xk3nYT1xVNGeiPEi/FjIF4AXSAC/uYdiCY=;
	b=pDcRKOFymOpEcHgkBhlY5Ac/P844ZkXBzm4s3EXDn3JxNepxwusPGaVeUREmZk3HgTGq
	 cU7TiJTy5Qj8s0lJtE8bt8n4YsggNbEi1OKz4KJIwJDnbnfOlzlQ1w/LOrTTaejP/++5t
	 pHzTiwkn2BvtHXx/6YX6zKri0IpyA90ATCHFJjw3Nj02sZsLTNY0WfRIugbD4sBdkkXPl
	 CWy9fVkJPx+/nimX+w6mUViMogt2NBGD+M0WwcY6BMBb8x3YhdUJCvm6xUTEk/ajAuQVK
	 Fn30ILU+inwBhQ8XhO5wBDFuNGawgoQWBv8TzoiWbEmyO51SYWj5Mg+6VFsIsEQID1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Qq4c5M/q";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0261D606A325
	for <rcu@vger.kernel.org>; Wed,  9 Dec 2026 18:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0261D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Qq4c5M/q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796842126;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=M67lfgGl2Xk3nYT1xVNGeiPEi/FjIF4AXSAC/uYdiCY=;
	b=Qq4c5M/qbofHauAwZVgOd38P9MzO0SCdxlxkIn0nhe5M2sOJKdvRQKdzIGLqE+VEH0vVJV
	MrRzbxe64+8Ew5OpOfxISKiTC/ulByNBEzfcbrmqchFlZLp89uVtipKWjTV/nILHkA1Esr
	Fe37GRHlqf4k0/nm305M8NRFd11pMdA=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-224-SqtUcFyEMtym80IAGpFDWQ-1; Wed,
 9 Dec 2026 18:48:42 +0000
X-MC-Unique: SqtUcFyEMtym80IAGpFDWQ-1
X-Mimecast-MFC-AGG-ID: SqtUcFyEMtym80IAGpFDWQ_1796842121
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E97591845531;
	Wed,  9 Dec 2026 18:48:40 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id A40781803A7A;
	Wed,  9 Dec 2026 18:48:38 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Wed,  9 Dec 2026 19:48:40 +0100 (CET)
Date: Wed, 9 Dec 2026 19:48:37 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>,
	Nickolai Zeldovich <nickolai@csail.mit.edu>,
	Tejun Heo <tj@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org
Subject: Re: [PATCH 1/3] rculist: introduce list_next_entry_circular_rcu()
Message-ID: <axmihekpNhK4km9t@redhat.com>
References: <axlw_LXTGRZynZLK@redhat.com>
 <8a6a6b63-33a2-48d7-8180-ad8e5fb8a216@paulmck-laptop>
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
In-Reply-To: <8a6a6b63-33a2-48d7-8180-ad8e5fb8a216@paulmck-laptop>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

On 12/09, Paul E. McKenney wrote:
>
> On Wed, Dec 09, 2026 at 04:17:16PM +0100, Oleg Nesterov wrote:
> > Add list_next_entry_circular_rcu(), an RCU-safe version of
> > list_next_entry_circular(). The next patch will add a user.
> >
> > Signed-off-by: Oleg Nesterov <oleg@redhat.com>
>
> Reviewed-by: Paul E. McKenney <paulmck@kernel.org>

Thanks!

> My guess is that you would like this one to go with the other two rather
> than via the RCU path.

Yes ;) I hope none of the RCU experts will object.

Oleg.

