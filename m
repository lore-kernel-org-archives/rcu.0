Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592531;
	b=ykenLrJxiGYai3bFMZ3PPVjI9mw1ploBDEl16suBjeKEXqyY0Vv8FozkH9twQdi5keeu
	 3Lt5BFKTbIJ/6emCsq1Xpi3deUH/Vf09wGXT9MSx5BcNvl5i+xlesIBsnFIQfUgF+12mF
	 sLJq8lv5XVMyN8pO5NJyx5NeEEoaOXO+90iMCS/kKuFUgOuNBsWJYkE+k7h96EtsVsQQD
	 dcoTE4d/zMtynjK1iTQ+vXfRiDX3ljfHm+sqH5dX5Hv1zJsnt5S/lFMruHcxjN/gCKa7m
	 +WO3tWvmutj4wNP5zMZbUh5qIyr0w8p4dXXPju5wRdN83NqAF5J6C2FSkoMQmwFvAzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592531;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=5x54VxQSxVbGA+xiQ+YostQ0zanTQI1sF2GFEGWPTWI=;
	b=hZU4CfF4XucX2+b0+qBjMDdezAJx3U6s4IiwdRZw34bFdTakQzbcInQjYgLIQr91vPsF
	 Kf1gYBlFaeP7+p65j8ACsiy0ZvAGeRPbB1/v5DFLFSR24yenxmoZbhjrESwVl8Q9SzWUg
	 CByEtShzDf8u7JQGlIZ5K0rYLGn6A9V2vgaN6bnFWagx0ljMtOZic8rJUZkAtqQka2I7Z
	 tN/QF83ySJGcrklA/4lTyO1TPKI+TkYHOtI8rRNAJAwEllkvvDr9RpUJebzrRIAoC4wzV
	 hv5rwheZkQ3CqV8ux1PwrwG26tQYVPnvzGec3FvQOM8UXLPB9lZiV36gMbhILudaMXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=C8XS4JmQ;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=waKo0B4a;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=C8XS4JmQ;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=waKo0B4a;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCDC3606A32F;
	Fri, 18 Dec 2026 11:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCDC3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=C8XS4JmQ;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=waKo0B4a;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=C8XS4JmQ;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=waKo0B4a
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id BB22E2245F;
	Fri, 18 Dec 2026 11:15:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797592528; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5x54VxQSxVbGA+xiQ+YostQ0zanTQI1sF2GFEGWPTWI=;
	b=C8XS4JmQYvdtbQ0qAQ//AwFBPO7P1m9BJXUrxDQnMGDVAeXsI9r44GUNN6DSoCRGtIM1lT
	01dXBqF0KPvqI4OtQwBVn5XsoW4BP2R306ywmn2qKlumPt5/s1m3/UYk0N++JATc62siQz
	lgBMnCEICQxjBsXZebWXu9QddK9FQfg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797592528;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5x54VxQSxVbGA+xiQ+YostQ0zanTQI1sF2GFEGWPTWI=;
	b=waKo0B4ahIspKBpS75MPMBBYeIyj7AS9DaIPhGRXq6jJ/5Xs7V+XgSrE0B08na/zEROdQN
	P+nCUf3eVLaWoXCw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=C8XS4JmQ;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=waKo0B4a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797592528; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5x54VxQSxVbGA+xiQ+YostQ0zanTQI1sF2GFEGWPTWI=;
	b=C8XS4JmQYvdtbQ0qAQ//AwFBPO7P1m9BJXUrxDQnMGDVAeXsI9r44GUNN6DSoCRGtIM1lT
	01dXBqF0KPvqI4OtQwBVn5XsoW4BP2R306ywmn2qKlumPt5/s1m3/UYk0N++JATc62siQz
	lgBMnCEICQxjBsXZebWXu9QddK9FQfg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797592528;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5x54VxQSxVbGA+xiQ+YostQ0zanTQI1sF2GFEGWPTWI=;
	b=waKo0B4ahIspKBpS75MPMBBYeIyj7AS9DaIPhGRXq6jJ/5Xs7V+XgSrE0B08na/zEROdQN
	P+nCUf3eVLaWoXCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B91DB134F4;
	Fri, 18 Dec 2026 11:15:21 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id wY/UKMkVJWutOgAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 18 Dec 2026 11:15:21 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 4B41219223A; Fri, 18 Dec 2026 12:15:21 +0100 (CET)
Date: Fri, 18 Dec 2026 12:15:21 +0100
From: Jan Kara <jack@suse.cz>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Jan Kara <jack@suse.cz>, "Paul E. McKenney" <paulmck@kernel.org>, 
	Frederic Weisbecker <frederic@kernel.org>, Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, 
	Joel Fernandes <joelagnelf@nvidia.com>, Josh Triplett <josh@joshtriplett.org>, 
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Lai Jiangshan <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, rcu@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH 0/2] Run the freeze_super() grace periods concurrently
Message-ID: <mvvgym557dieppoctjlmxrh2du352tqog7no6cez6x3k6k27w7@75vusskzzl6e>
References: <20261214-feat-freeze-gp-v1-0-8d918c36ad7f@linux.dev>
 <vrvwakcmvvxy5imxiwqirpziaqni73r4qvuyhlns4z3hhl3rle@sszu6txywvcq>
 <20261218013046.3141417-1-qiliang.yuan@linux.dev>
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
In-Reply-To: <20261218013046.3141417-1-qiliang.yuan@linux.dev>
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_COUNT_THREE(0.00)[3];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[17];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	MISSING_XM_UA(0.00)[];
	FREEMAIL_CC(0.00)[suse.cz,kernel.org,nvidia.com,joshtriplett.org,gmail.com,goodmis.org,efficios.com,linux.dev,zeniv.linux.org.uk,vger.kernel.org];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.01
X-Spam-Level: 
X-Rspamd-Queue-Id: BB22E2245F
X-Spam-Flag: NO

On Thu 17-12-26 20:30:46, Qiliang Yuan wrote:
> On Thu 17-12-26 16:16:04, Jan Kara wrote:
> > On Mon 14-12-26 07:40:42, Qiliang Yuan wrote:
> > > freeze_super() waits for three RCU grace periods back to back, one for
> > > each sb_writers level, and they make up most of the time it takes to
> > > freeze an idle filesystem.
> >
> > True, but why does it matter? You don't freeze filesystem that often...
> 
> Not by hand, but device mapper freezes the filesystem on every suspend
> with lockfs, which LVM does for each snapshot, resize and pvmove step,
> and qemu-guest-agent freezes every mounted filesystem in turn to
> quiesce a VM before a backup or a disk snapshot.  Writers block from
> the moment the first level is held until the freeze completes, so the
> second and third grace periods add to that stall.

I understand but neither of these seem like operations you do every second
or even every minute...

> Measured on the same 32 vCPU VM, booting each kernel three times
> alternately, median of the per-boot medians of 15 runs, range of the
> per-boot medians in parentheses:
> 
>   operation                  before (ms)          after (ms)          change
>   dmsetup suspend, ext4 LV   32.3 (32.3-32.5)     19.6 (18.5-19.7)    -39.3%
>   lvcreate -s, ext4 origin   193.2 (192.3-197.0)  178.7 (174.7-184.6)  -7.5%
>   freeze 4 ext4 in turn      105.5 (99.4-106.9)   53.0 (51.9-54.8)    -49.8%

OK, the numbers are nice but that assumes quiescent filesystem (once you
have to do writeback and transaction commits, I presume that's going to
dominate overall latency). But what I'm really after is: What is the real
world motivation of this? Do you have some production workload where these
gains would make a difference to you?

								Honza
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
