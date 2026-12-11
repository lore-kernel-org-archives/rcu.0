Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996239;
	b=qWDsjtMAPAaQ66ZepR4YPXfOF3brKwlnQ1RSPLRtnHqZuksYiKm3EJDke4nqtAsWKUSy
	 LvsimCZPDgXed6LAnE1fn2pDDha8mTOSqyeq0kIEIdInrMD6YrprIiQ5blT1sjSxQW+Po
	 t0nx0j4bnDFiaUQXLmDac5nuW23AvNz8Zle/PTEsoB0jLSHhpQoBawVzqmNisMzh6kVOy
	 yWazhyGnijyApJMP/ulnnVadGxtZp1C2yXM7bc0B8dGacqbhQxDpTVPQJ17o+ejl+6dgA
	 C0g0t5qMQh5DxWLtfBICZZUc188G1e1kyM7lYsusQk6WT+clYHfl9O5pr4uAYBbW7lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996239;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wsmSv3WAC/09neq3nXlHgxGF8MRyfv9VLrF154pdbbY=;
	b=I9XT5Z6c6cq8PDtvJ6wNcmilKtV0HT0RP0cDU8l1v1o9O1kPfqLU5fvr51KtFgrFxB+v
	 F4AVHjzZxtTHEXdEcgr/48b2eEG5GW564apt4Daj0Si7BWJ55PkreIm57JWEifXsfBtKi
	 p1KR5COBosWEzoGKyK6B8rpdhUObRRf6Kd4rGNRAb6jDQ+B7kNnW5/I6kOGKHmHuOIkJ+
	 gJaBv5S3OMBw/XojBO8bqg3o0hRAZ8jvrS4YWvhdpYm9jmofaT4jzF3KtpZii1MMVLac/
	 1qUDwItSy5FkKFwu5HXMo++0P97FK9xpNF6y4FAwbXOYRJvEWamGTAOIzSwFMgjME8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bu0xu+YS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E62606A31A;
	Fri, 11 Dec 2026 13:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bu0xu+YS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B64681F0092B;
	Fri, 11 Dec 2026 13:37:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996239;
	bh=wsmSv3WAC/09neq3nXlHgxGF8MRyfv9VLrF154pdbbY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bu0xu+YS5EOqqn1bislvVnvYBFVZQY7HpJDTQORdOHdadtm7O71yGvvlSvZiWz+rM
	 v4oSuTRy1UX+awAjnD9WuYOVIyePFZT8Sc6/eHnqPND66FJWWXTYVYJaw8I7Lx4b9T
	 9O6+sQMyi+PcZh3taZuL48S3ysa4/kMw3LR51AHbxbj9iZ2+OrurnPK6m/qHSaFLN2
	 QWYYankVOFBSa+SIwVtA8aFDQa7KA/kVx8ZEQ6beUB4G0Lvi6biiH6Z65AlvNKuN0B
	 fMzxYMZIJt13tuGJjvDwTV6IG3niNmnlH4mbJGoL6KdKxM275kPU2pSb4sPRV9p3pl
	 LuRkN7MvTcNXw==
Date: Fri, 11 Dec 2026 14:37:03 +0100
From: Christian Brauner <brauner@kernel.org>
To: Ye Liu <ye.liu@linux.dev>, Tony Luck <tony.luck@intel.com>, 
	Reinette Chatre <reinette.chatre@intel.com>, x86@kernel.org, Jann Horn <jannh@google.com>, 
	Jan Kara <jack@suse.cz>, Al Viro <viro@zeniv.linux.org.uk>, 
	Andrew Morton <akpm@linux-foundation.org>, Alexey Dobriyan <adobriyan@gmail.com>, Ye Liu <liuye@kylinos.cn>, 
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>, Oleg Nesterov <oleg@redhat.com>
Cc: Michal Hocko <mhocko@suse.com>, SJ Park <sj@kernel.org>, 
	Gregory Price <gourry@gourry.net>, Lorenzo Stoakes <ljs@kernel.org>, peterz@infradead.org, 
	paulmck@kernel.org, mingo@redhat.com, rostedt@goodmis.org, jpoimboe@kernel.org, 
	mic@digikod.net, tglx@kernel.org, david@kernel.org, linmiaohe@huawei.com, 
	nao.horiguchi@gmail.com, rafael@kernel.org, gnoack3000@gmail.com, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, rcu@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-security-module@vger.kernel.org, rientjes@google.com, shakeel.butt@linux.dev, xu.xin16@zte.com.cn, 
	chengming.zhou@linux.dev, will@kernel.org, boqun@kernel.org, frederic@kernel.org, 
	neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com, josh@joshtriplett.org, urezki@gmail.com, 
	juri.lelli@redhat.com, vincent.guittot@linaro.org, paul@paul-moore.com, 
	jmorris@namei.org, serge@hallyn.com, pavel@kernel.org, lance.yang@linux.dev, 
	mhiramat@kernel.org, pmladek@suse.com, longman@redhat.com, 
	mathieu.desnoyers@efficios.com, jiangshanlai@gmail.com, qiang.zhang@linux.dev, 
	dietmar.eggemann@arm.com, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, mark.rutland@arm.com, Dave.Martin@arm.com, james.morse@arm.com, 
	babu.moger@amd.com
Subject: Re: [PATCH v4 13/15] fs: convert process/thread iterators to
 for_each_*_rculock
Message-ID: <20261211-erfunden-konflikt-hartgesotten-ef2aa0e00025@brauner>
References: <20260921092101.89285-1-ye.liu@linux.dev>
 <20260921092101.89285-14-ye.liu@linux.dev>
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20260921092101.89285-14-ye.liu@linux.dev>

On Mon, Sep 21, 2026 at 05:20:59PM +0800, Ye Liu wrote:
>  fs/proc/base.c        | 4 +---

For the procfs part:
Acked-by: Christian Brauner (Amutable) <brauner@kernel.org>

-- 
