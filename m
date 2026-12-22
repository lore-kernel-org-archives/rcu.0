Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933422;
	b=Q4FkmVJ2Mjh38lhXkwSSZ/HQRPZCKxHUtsV3hIOv2gO/1Rv9RimjDw/oJSAEB99fyuh5
	 BKxyw8UaI+M7LwIdunmc2goN7Iv/7Wo/XZTefES1bskwbY2i4f2UDtdN06/70xvVj39z/
	 C2Xj2XbcNU1h+wjZNZJnC30a7K/a0OSzK0uDjWqkC7nc3nf60OFHdDZxjIYgMxDpRF7X0
	 Fe2L6rM2Cioq3vT2w/uuZHUQPhmTtWU+INWlUljJJ1gPwYZ1V0EvIxG3WX8lrSdNBxOS3
	 aEDPTNJB/FWNQRZcGlyHDlzXF8HPqfzgos/XGEEeUx5gBcu4vl6jC+fsnuZyMskAzYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933422;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=PBAJNTmbAp9TNJklcHqWWUUM9olv/8Z95qGEsAsaXPE=;
	b=sbnSBLhIuuDz41dXNRQG5j8SsoGo/31J4iOqQwMzBbLtcFu4JFOgYxVlz5xlbAA302jG
	 w0tjj0gd2HQTo0sEsKpoBRS7JR+BklPy5cU7kJoi79W4r3u8gETBd7Ke+KVLcpccSF9B/
	 VSMVcjJmP7BA3S16JEHTZsHNIsVI8WDHxeBwJv0lDB7UJFduHMWKgVHZWsdbaYBAU3ljT
	 Th/zPmi1KnpFo/YCYssoqhq0CMRwjOJhxbw/zcWoHqCet1+gBystkJYiTvk3DM/s83It0
	 ShQsgPCvHnoFP+CQ2feqyvDcmnqcnpUtLgbX/JZMfAb+wdOoLJiWjL7gbUlfdFUZCxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=i1rzRBSk;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=fI+s8EYT;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=i1rzRBSk;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=fI+s8EYT;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC40606A31A;
	Tue, 22 Dec 2026 09:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAC40606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=i1rzRBSk;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=fI+s8EYT;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=i1rzRBSk;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=fI+s8EYT
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 6B2061FA83;
	Tue, 22 Dec 2026 09:56:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797933414; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PBAJNTmbAp9TNJklcHqWWUUM9olv/8Z95qGEsAsaXPE=;
	b=i1rzRBSkHR5bdVhG8uhWU7XFghRAjei8iffxS8lJKV6rTv18UUumLBJspStR0+HdHFtAmx
	g7EHWomMsL8rp35sa6M+zWvAC3qrKvhbnIeZ+jAvMpZE4nZQ++uMpkIZ5bEmlLRU0o/mQJ
	wgZEM7ZQHjtlmM/QroVpOVz1ZEn0vRI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797933414;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PBAJNTmbAp9TNJklcHqWWUUM9olv/8Z95qGEsAsaXPE=;
	b=fI+s8EYTuydCzd3mfknk+s6i5TDKFIC5Q3rXPhr+L3KuiET1hlxoz5L+gvRanIytMPlt8f
	OmMgU6mm6cFmd+DA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797933414; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PBAJNTmbAp9TNJklcHqWWUUM9olv/8Z95qGEsAsaXPE=;
	b=i1rzRBSkHR5bdVhG8uhWU7XFghRAjei8iffxS8lJKV6rTv18UUumLBJspStR0+HdHFtAmx
	g7EHWomMsL8rp35sa6M+zWvAC3qrKvhbnIeZ+jAvMpZE4nZQ++uMpkIZ5bEmlLRU0o/mQJ
	wgZEM7ZQHjtlmM/QroVpOVz1ZEn0vRI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797933414;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PBAJNTmbAp9TNJklcHqWWUUM9olv/8Z95qGEsAsaXPE=;
	b=fI+s8EYTuydCzd3mfknk+s6i5TDKFIC5Q3rXPhr+L3KuiET1hlxoz5L+gvRanIytMPlt8f
	OmMgU6mm6cFmd+DA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 485B21339F;
	Tue, 22 Dec 2026 09:56:54 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id jE0CB2ZJKmvgNQAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 22 Dec 2026 09:56:54 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 7B8141C0D32; Tue, 22 Dec 2026 10:56:53 +0100 (CET)
Date: Tue, 22 Dec 2026 10:56:53 +0100
From: Jan Kara <jack@suse.cz>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: "Paul E. McKenney" <paulmck@kernel.org>, 
	Frederic Weisbecker <frederic@kernel.org>, Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, 
	Joel Fernandes <joelagnelf@nvidia.com>, Josh Triplett <josh@joshtriplett.org>, 
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Lai Jiangshan <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	rcu@vger.kernel.org, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH 2/2] fs: overlap the grace periods of the freeze levels
Message-ID: <sg3njlqhz3ei4jooeiacu7ejrasose56kqonb3tlvvb6k4fokr@fz256ybtxrye>
References: <20261214-feat-freeze-gp-v1-0-8d918c36ad7f@linux.dev>
 <20261214-feat-freeze-gp-v1-2-8d918c36ad7f@linux.dev>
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
In-Reply-To: <20261214-feat-freeze-gp-v1-2-8d918c36ad7f@linux.dev>
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MISSING_XM_UA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[17];
	RCVD_COUNT_THREE(0.00)[3];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[kernel.org,nvidia.com,joshtriplett.org,gmail.com,goodmis.org,efficios.com,linux.dev,zeniv.linux.org.uk,suse.cz,vger.kernel.org];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,linux.dev:email,suse.com:email]
X-Spam-Score: -12.80
X-Spam-Flag: NO
X-Spam-Level: 

On Mon 14-12-26 07:40:44, Qiliang Yuan wrote:
> freeze_super() blocks the three sb_writers levels in turn: new writes,
> then page faults, then, after syncing the filesystem, internal writers.
> Each sb_wait_write() takes a percpu_rw_semaphore for writing, whose
> rcu_sync_enter() waits for an RCU grace period before the semaphore can
> be taken.
> 
> The three grace periods are independent but elapse back to back, so
> they make up most of the time it takes to freeze an idle filesystem.
> 
> Start the grace periods of the page fault and internal levels with
> rcu_sync_enter_nowait() before blocking writes, so that they elapse
> while freeze_super() waits for the first level and syncs the
> filesystem. Readers of those levels take their slow path from then on,
> and the extra rcu_sync references are dropped once each level is held
> or the freeze fails.
> 
> On a 32-vCPU VM, freezing an idle filesystem on a 1 GiB null_blk disk
> one second after a small write, booting each kernel three times
> alternately, median of the per-boot medians of 15 freezes, range of the
> per-boot medians in parentheses:
> 
>   filesystem  before (ms)          after (ms)           change
>   ext4        30.20 (29.38-30.94)  14.99 (14.86-15.70)    -50%
>   xfs         31.78 (30.44-31.96)  16.00 (15.40-16.54)    -50%
> 
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>

Looks good to me! Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/super.c | 17 +++++++++++++++++
>  1 file changed, 17 insertions(+)
> 
> diff --git a/fs/super.c b/fs/super.c
> index c5a0658f7aaf3..1c417bd94c5a1 100644
> --- a/fs/super.c
> +++ b/fs/super.c
> @@ -2000,6 +2000,17 @@ static void lockdep_sb_freeze_acquire(struct super_block *sb)
>  		percpu_rwsem_acquire(sb->s_writers.rw_sem + level, 0, _THIS_IP_);
>  }
>  
> +/* Start the grace period that sb_wait_write() at @level will need */
> +static void sb_prepare_write(struct super_block *sb, int level)
> +{
> +	rcu_sync_enter_nowait(&sb->s_writers.rw_sem[level - 1].rss);
> +}
> +
> +static void sb_unprepare_write(struct super_block *sb, int level)
> +{
> +	rcu_sync_exit(&sb->s_writers.rw_sem[level - 1].rss);
> +}
> +
>  static void sb_freeze_unlock(struct super_block *sb, int level)
>  {
>  	for (level--; level >= 0; level--)
> @@ -2238,16 +2249,21 @@ int freeze_super(struct super_block *sb, enum freeze_holder who, const void *fre
>  	sb->s_writers.frozen = SB_FREEZE_WRITE;
>  	/* Release s_umount to preserve sb_start_write -> s_umount ordering */
>  	super_unlock_excl(sb);
> +	/* Let the grace periods of all levels run concurrently */
> +	sb_prepare_write(sb, SB_FREEZE_PAGEFAULT);
> +	sb_prepare_write(sb, SB_FREEZE_FS);
>  	sb_wait_write(sb, SB_FREEZE_WRITE);
>  	__super_lock_excl(sb);
>  
>  	/* Now we go and block page faults... */
>  	sb->s_writers.frozen = SB_FREEZE_PAGEFAULT;
>  	sb_wait_write(sb, SB_FREEZE_PAGEFAULT);
> +	sb_unprepare_write(sb, SB_FREEZE_PAGEFAULT);
>  
>  	/* All writers are done so after syncing there won't be dirty data */
>  	ret = sync_filesystem(sb);
>  	if (ret) {
> +		sb_unprepare_write(sb, SB_FREEZE_FS);
>  		sb->s_writers.frozen = SB_UNFROZEN;
>  		sb_freeze_unlock(sb, SB_FREEZE_PAGEFAULT);
>  		wake_up_var(&sb->s_writers.frozen);
> @@ -2258,6 +2274,7 @@ int freeze_super(struct super_block *sb, enum freeze_holder who, const void *fre
>  	/* Now wait for internal filesystem counter */
>  	sb->s_writers.frozen = SB_FREEZE_FS;
>  	sb_wait_write(sb, SB_FREEZE_FS);
> +	sb_unprepare_write(sb, SB_FREEZE_FS);
>  
>  	if (sb->s_op->freeze_fs) {
>  		ret = sb->s_op->freeze_fs(sb);
> 
> -- 
> 2.43.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
