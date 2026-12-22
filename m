Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933445;
	b=gvJsukw5boAMbWc/G0J4GqKYd7gS9VWF77Y3sX34Qy/tZ102ZlDG7zV4p9fh7UgTfNuw
	 ZN2p3FyRufVdHw9zZssB07dnK8GsP25cuFnyrRziaYaNSaxWDjgec87/L9lQTITxpq3JV
	 UGJLnOLcSx5l/cEfiP4bMF+zvu5e4ubQUN9Udaz5AJxC24XIzxYTQzTmPuYfaSb4E7k9T
	 KwY40kEqoPEGvklaSTLJXSOfyCQ/O+lYqQ1L4xVsiC1+c5tS/etbto3EBpOrHmdQuLMlj
	 poSdQ8Yb9y2KTLpanwbAa5mWuJ4Y+QsQpsl9s6msLmhV8L9zIfaRDeoJkQjc8sKUbEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933445;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=LZLFS496hPcyam6Uhw+Zk4OpHYGhEyvzNUu6oiGaRqo=;
	b=mxXFbMiikoiriqxLQgMabFKzhRGuLYpOMVBzTZcR5vTDJIy1I8UwhQK5FTDmKN3UYXrI
	 GOSRWHYqn7yG5LPQwT5GjSPMTOtfg5W3pMb9FELA4E7/tUhfYFQWh0mNp+e2zYccvZqtE
	 489ECmHA5FqOvt/5xGxSxl4PnuXVX0Pc6QK3N9bVtL7ppICrt5ZRaMeQgH3hYa48xmwrA
	 UA05qLMsm2PjrareG2sYGq/XjuI0DuqUG+dfheMWPjoAXJsm2y17Tnk7n3RBpmV43SxMv
	 fAzNvBtanDrW/CC7Iwl2aovI8BzrC4AwyciibgV09jUE/CEKixFQdNpXbVPmZ+AQkpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Y48bMskD;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4OlxCaXu;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Y48bMskD;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4OlxCaXu;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2613B606A31A;
	Tue, 22 Dec 2026 09:57:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2613B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Y48bMskD;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4OlxCaXu;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Y48bMskD;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4OlxCaXu
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 75FA31F45E;
	Tue, 22 Dec 2026 09:57:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797933443; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=LZLFS496hPcyam6Uhw+Zk4OpHYGhEyvzNUu6oiGaRqo=;
	b=Y48bMskDCRv1mpc2xvQUdYkB4IP9Eou3GqgeUT2cHYj5jYFkfcaWdnBFE7IInfrN5XcBU4
	kKO+Oirs5xlsGD88BAcjw61PKvLBIqkTWIRAiCcCvJul/MFmUEVFeYAZX4cy1lQw0/eYDu
	2QZ4d7CNjLXa2NdDZ/PQPeilFoqd8DI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797933443;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=LZLFS496hPcyam6Uhw+Zk4OpHYGhEyvzNUu6oiGaRqo=;
	b=4OlxCaXuhgsnZ2Jk/ybH2p4Z7//tb/VGolCn8iVCy4e+SruMOjOAtnaPkihL1DriG+HLmc
	tSGBaw1j1IhYqAAg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=Y48bMskD;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=4OlxCaXu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797933443; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=LZLFS496hPcyam6Uhw+Zk4OpHYGhEyvzNUu6oiGaRqo=;
	b=Y48bMskDCRv1mpc2xvQUdYkB4IP9Eou3GqgeUT2cHYj5jYFkfcaWdnBFE7IInfrN5XcBU4
	kKO+Oirs5xlsGD88BAcjw61PKvLBIqkTWIRAiCcCvJul/MFmUEVFeYAZX4cy1lQw0/eYDu
	2QZ4d7CNjLXa2NdDZ/PQPeilFoqd8DI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797933443;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=LZLFS496hPcyam6Uhw+Zk4OpHYGhEyvzNUu6oiGaRqo=;
	b=4OlxCaXuhgsnZ2Jk/ybH2p4Z7//tb/VGolCn8iVCy4e+SruMOjOAtnaPkihL1DriG+HLmc
	tSGBaw1j1IhYqAAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 618141339F;
	Tue, 22 Dec 2026 09:57:23 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id TbEhFYNJKmsBNgAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 22 Dec 2026 09:57:23 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 0B1A51C0D5C; Tue, 22 Dec 2026 10:57:23 +0100 (CET)
Date: Tue, 22 Dec 2026 10:57:23 +0100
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
Message-ID: <yjun4rmcrorcgshyzznbpt7lwv5okwjz7x4wbkxsui2ffnq3rc@753ag3m3bcqk>
References: <20261214-feat-freeze-gp-v1-0-8d918c36ad7f@linux.dev>
 <vrvwakcmvvxy5imxiwqirpziaqni73r4qvuyhlns4z3hhl3rle@sszu6txywvcq>
 <20261218013046.3141417-1-qiliang.yuan@linux.dev>
 <mvvgym557dieppoctjlmxrh2du352tqog7no6cez6x3k6k27w7@75vusskzzl6e>
 <20261218122316.402548-1-qiliang.yuan@linux.dev>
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
In-Reply-To: <20261218122316.402548-1-qiliang.yuan@linux.dev>
X-Rspamd-Queue-Id: 75FA31F45E
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[17];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_THREE(0.00)[3];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[suse.cz,kernel.org,nvidia.com,joshtriplett.org,gmail.com,goodmis.org,efficios.com,linux.dev,zeniv.linux.org.uk,vger.kernel.org];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+]
X-Spam-Level: 
X-Spam-Score: -13.01

On Fri 18-12-26 07:23:16, Qiliang Yuan wrote:
> On Fri 18-12-26 12:15:21, Jan Kara wrote:
> > I understand but neither of these seem like operations you do every second
> > or even every minute...
> [...]
> > OK, the numbers are nice but that assumes quiescent filesystem (once you
> > have to do writeback and transaction commits, I presume that's going to
> > dominate overall latency). But what I'm really after is: What is the real
> > world motivation of this? Do you have some production workload where these
> > gains would make a difference to you?
> 
> Yes.  Our cloud takes application-consistent disk snapshots and backups
> of customer VMs through qemu-guest-agent, which freezes every mounted
> filesystem in the guest in turn and thaws them once the snapshot is
> taken.  Guest writers stall from the moment the first filesystem is
> frozen until the thaw, so what matters is not how often this runs but
> how long each stall lasts, and the freeze time adds up over all the
> filesystems in the guest.  That is the "freeze 4 ext4 in turn" row
> above, 105.5 ms down to 53.0 ms.
> 
> Writeback does not take the saving away.  The patches start the grace
> periods of all three levels when the first level is taken, so the
> second level's grace period elapses together with the first, and the
> third level's elapses during sync_filesystem() instead of after it.
> With dirty data the freeze still completes about two grace periods
> earlier; only the relative gain is smaller.

Thanks for the explanation! I'm fine with the patch then.

								Honza
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
