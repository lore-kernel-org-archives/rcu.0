Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427499;
	b=l4V8ILuMfjjHBI41qDSBueSgDJmFxR0mxxeDEmwAJpcl3lHzn+/vGjLgDf1KZC+DAUXr
	 OvQoQb4vj2ihCdKFElKurcdmQ6ax9cniFu/duAApPjtZDRyNnpNYBeid/h2x7pTeo5Ys9
	 rWKt7qFQ+5ri+B8+IG34xJw5RP+oVI+weeBDbIt6BTh6Ijk6mwZFOuq6rcwwU4IpYiNYY
	 toDXyAwksU0G6M75MyWrkGqEnFfxDFD4iQfiA+/zJlRQgDs0ZemfuRNrQIeEPcYyLRZls
	 cw8MazaeOXjtOMxLWLxcTtUz+u+Wtgg4IojgPsQpN6JZbxTYfom1JDtLtqP5J+H+87Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KwQ9iulr8z/YoJTKBPYMYTId8dHcvqZdGRx9rXFJuI4=;
	b=R98Gq8j35OJItQo3eEYmjR86UmrLH4WVH/TgjugJ+55CMriSg9hfq6Of8WTQ7M3m2h2E
	 v+PBjiBDFDmuWcvi6VCFV1P6PNLE7xmSuA056biVDg2YfVuWr/RwwENzy/U4esix6cJz2
	 qZ+5nM4XenuuNucLE7+iLzQY5UXlNoAHa6TcksZJlc4yG08ovUksNNl+45DzyySie+qJL
	 ieZB7NVC2d7xlPbvUI0EjNZBmxe79NFJOoN+x6ZYJNS8BlTwmMTTxo3KrMd15wP3ti7R7
	 VI+1cDLj7s9lck2uee3D0Jxik6xnEMfp0FROGfuWPnvHCzYYr/f7axqgQs795R4TZPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=IIgFwuGB;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E222606A31F
	for <rcu@vger.kernel.org>; Mon, 28 Dec 2026 03:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E222606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=IIgFwuGB
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-95157d59e0cso547817385a.2
        for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 19:11:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798427497; x=1799032297; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KwQ9iulr8z/YoJTKBPYMYTId8dHcvqZdGRx9rXFJuI4=;
        b=IIgFwuGBjllecckXIxTrum0PYQAWjngFKvkO896HOtgtFT1LvHPiwUU2jsXR8iWoW5
         8zIw2Jgv4osD77PZKU3wh1be4+LZJcrKsEB13QYKcbh1KDaCc/IoSfVYbPlxzkHZmGQx
         BlfeiWmRKqvt+6nHbZZ49SAs3tw1HZn5XQDrhiFNLbvnMyZl2jDeG6/OTXtPq/5mMNUH
         Kj4/c7r1YybOgOUpy1k2SGZFhVzIBf4pdyuwZREJk0PV0lrnipEZsntgQ8/O/6WmEx7q
         XNP3H7md9cki7JYQa1CtiLnayfOPfqGHB4MhsD+PsH2nF0sqE9XN1eq/4bgDyOE3vtfb
         NdZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798427497; x=1799032297;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KwQ9iulr8z/YoJTKBPYMYTId8dHcvqZdGRx9rXFJuI4=;
        b=m9WOfzykXeZFyaCto1somK2k1aV66j7Cm4oHg2h7EDdLVPRUBSV2bvJBJyYcpE3IBF
         j18BSHvid+0VNqPtj3e0+4zyCcnqHHpd8kH/4+kvbaZ7FEkSDnJB6fu4rWWxJR2Rzq9u
         P8fJoG5MN2dAXiRg//zYmiOu0lNnEtsXqJdbWl4I9bcFyj+3HIlU1DsgiNz8TPnF9w3s
         H5DCy7ZR0QePJpCXjT7yaVW67RG/I/DO8uJFcpS4V7AHVgf0I67bnH0sYdIEO2oisOWe
         uMXr4hHIC9Y5cTtwgFoH9WP09cI28V+XWqDGWokmz1S/A2Sf4GoX/olO9MPEooa0x6G0
         L+vA==
X-Forwarded-Encrypted: i=1; AL+hErF77NC/M0QlrOyduMAEKxOE84Qpq9mnhghSBWoJ6i9+HECWghjjp/yebJ8OrhZqG3xI5f4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4p+hWkqtkEELyjaeJtBuIpId57+XAnlMK36Fe11bAkNDKmAf1
	QJRkF7Dmowb9+a1Ddl+BwaECIn7mfkCNGU9waoC/FPVYUgujrFYN/8dxNU5d11dk2A==
X-Gm-Gg: AZFdTZdbu4HBXZUBgus5gsoNMWQarAf+Bq54UqhmatdNbfW3p+lrhSUUlsf03cE9mta
	u5SfYAOlHYkq54wIjzpCLzdkzqZxDocuwyKxosVmjq9EebcQoVsGx0Nh9Csi55O9wySsJvkf7EM
	YtmgKy9TYIQslIjWHgd+Wh7jXpyjJiL4XpxXFMMt4NFVdI3DXMBAQtQrRA9dZSSLuePmzLLByU5
	yPM+4GHMfuiBXN0L5d8ewtcbukqx1/wrsibWiJNbGGBvdWplS6jTFaQ9ntEIqbARbGUYOxBFSCG
	aKvka8WWMOTp0mjtyl93yTYOrnPg5pbKlhQW9nCt09ib530VHUfKszswQyRVcgjaE9KynUCc+Uv
	f7hQOYx7lcuVnJ7GLK5Cmha+7TBawzdezY2GViVQn9qSbvnXas9qqBMhczlbc7Cq16azXeaX6Xs
	A3z1r9hKE76c+CqcpcuVxB61L1QX7XxumorCSgkQbrgZ7uP4hd0/3usirsSXgfCgJGBypB8CnTk
	90lK+BfVe/u0FE2FcOWbgyJq8thMlm0fSGep4U70oa9DAJXoqtF88IDMrDOSav43J66Hs28LREr
	p6hAP2p5/dR6qVeIKkb8WZAGoYbPp2JuKJ14PO16QDDsNUpZuoI=
X-Received: by 2002:a05:620a:2a12:b0:94c:b4e5:a911 with SMTP id af79cd13be357-95627842395mr3151530385a.8.1798427497356;
        Sun, 27 Dec 2026 19:11:37 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::83b6])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfbf101csm2085666685a.32.2026.12.27.19.11.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 19:11:36 -0800 (PST)
Date: Sun, 27 Dec 2026 22:11:33 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: "Paul E. McKenney" <paulmck@kernel.org>, rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org, Andrea Parri <parri.andrea@gmail.com>,
	Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Boqun Feng <boqun@kernel.org>, Nicholas Piggin <npiggin@gmail.com>,
	David Howells <dhowells@redhat.com>,
	Jade Alglave <j.alglave@ucl.ac.uk>,
	Luc Maranget <luc.maranget@inria.fr>, lkmm@lists.linux.dev,
	Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	Helge Deller <deller@gmx.de>, linux-parisc@vger.kernel.org,
	linux-arch@vger.kernel.org,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>, netdev@vger.kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	Christian Brauner <brauner@kernel.org>,
	Akira Yokosawa <akiyks@gmail.com>,
	Daniel Lustig <dlustig@nvidia.com>
Subject: Re: [RFC PATCH 0/4] rcu: Order initialization before the stores
 after rcu_assign_pointer()
Message-ID: <33e532e7-3c75-4fc9-b5e3-b42369321419@rowland.harvard.edu>
References: <cover.1798403086.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <cover.1798403086.git.mathieu.desnoyers@efficios.com>

On Sun, Dec 27, 2026 at 03:32:22PM -0500, Mathieu Desnoyers wrote:
> On arm64 and parisc, the memory model allows an RCU reader to see an object
> before its initialization. The reader would then follow an invalid pointer,
> and could crash the kernel.
> 
> This needs an updater which does two steps in the same critical section:
> 
> - it publishes an object with rcu_assign_pointer(),
> - it then stores a pointer to this object in another place, without
>   rcu_assign_pointer().
> 
> rcu_assign_pointer() orders the initialization of the object before its own
> store, but not before this later store. These updaters do the two steps:
> 
> - RCU lists, when an entry is added and the entry before it is then
>   deleted: sctp, nf_tables, mac80211 and TCP congestion control.
> - RCU lists which are also read backward. list_add_rcu() alone does both
>   steps, for ->next and then for ->prev: the namespace tree.
> - rbtrees, when the insertion does a rotation: xfrm and nexthop.
> 
> Only the list users in networking and most users of the rbtree were
> checked. Other code can have the same problem.

It seems that things like list deletion have other problems in addition 
to this one (although this is a particularly bad manifestation).

For example, suppose you have an RCU-protected list containing A, B, C, 
D, and E, and you do:

	list_del_rcu(D);
	list_del_rcu(B);

Naively, it would be logical to assume that a reader traversing the list 
could encounter A, B, C, E but would never encounter A, C, D, E.  But 
the unordered stores used by list_del_rcu() do not guarantee this.

Maybe a better solution would be just to use store-releases in 
list_del_rcu() and related routines.  What do you think?

Alan Stern
