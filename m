Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478108;
	b=hTNn8ykwymwzLp/CYwborEq4/4rshFos+AAJYsFwTBCvSxpdBnFY0B8hxUYi7JcNfiar
	 D6fibxHfcyXdI3TnXmbFNjMMvgEhvJ2s5nocg8qvqOnGzZYEfJLJ5chT7hVcRrfrmogeo
	 aNUVpDEBlUdvzuUT10cmsW+/Tyc2x3p50VnRCMwf2bhTUYOtXFOWtdMfoL6bImnHoJ3gp
	 2R1UCtbJlcKt+gDxkg9dyGYUkimG58uw9ZiLqu6sXy+dqCqyUwFMt3LqVF5bk+1dbU9EZ
	 LEDmWyCdygq9gwWDEO6/tptagXzsNb8i5ADGQGRO8ZisyX781hbN5hK8sbJ1OFj6cjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478108;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=mUqa66ZH/1MFY1PDfS0xCP1Qude5pJ5rWJ/xPh99F5Q=;
	b=y/Jw0RzjIDQcVAh50gbloyB4CV26Zi1HDPd1VKtrJo5Q8GEJ+svf93ZF/fjBHnOmD6Pa
	 y8NB96XRt8Rw2c+axxIDJIsFad5mfg92NgrlPrun27wFODdy7YnVOyN2GiqFMyAil9tF6
	 txiUdnmOSIKEKmfb30M+RV1v4ASLoP5KpcL6/lOpiBNgHGvRg147qS1LDJkbo3oWkfD5b
	 XEqJhjRGz86doU10RDzwZTaNosnkOSVoXoUKqunc9/uULNVTerS07jiQlcITF2GLxOLMm
	 9N+N7j2mhmlQWbvXjNXxCmNkz/59gmWdXeTTR2Z2c/kOSKUvvxrQF7jL59ze5dcpCyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Gg/vlUuv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9542E606A335;
	Mon, 28 Dec 2026 17:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gg/vlUuv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C18BD1F000DA;
	Mon, 28 Dec 2026 17:15:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478108;
	bh=mUqa66ZH/1MFY1PDfS0xCP1Qude5pJ5rWJ/xPh99F5Q=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Gg/vlUuvvqWv1tV4CgBJweNbWG5jdH++7wQcPD59CgFbUZdwgtcx8baEqVifhsNXa
	 G4+VBkF7/juZYdufsZrbOSZIe8wuQfoXGOGBWP/PGksKRMQroVpLmACKt0supS/0kN
	 PuMkXUvN6BwDRK3KfAg9nWsrojZj6ds8O+fErqqHB6znoPsHGWN6t2ei8aDwpfIfGz
	 TotfLKc7GYBu7KQ8+nWTCOX58hmypR7XqX+OgEB/UxcKAUuWjyCLM89HnfEsW6HqSq
	 AMmmeUraZ3uUG8r+NgDHy399H4q7sfU0/VzLdZwfOgTh9tmpT4uGgCBC5dfz06fEc1
	 B1x7cW8kQCqog==
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 9/9] MAINTAINERS: Add drm::JobQueue to drm_sched's
 entry
From: Daniel Almeida <daniel.almeida@kernel.org>
To: Philipp Stanner <phasta@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Matthew Brost <matthew.brost@intel.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, "Paul E. McKenney" <paulmck@kernel.org>, 
 Frederic Weisbecker <frederic@kernel.org>, 
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, 
 Joel Fernandes <joelagnelf@nvidia.com>, 
 Josh Triplett <josh@joshtriplett.org>, Uladzislau Rezki <urezki@gmail.com>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Lai Jiangshan <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>, 
 Lyude Paul <lyude@redhat.com>, 
 "Joel Fernandes (NVIDIA)" <joel@joelfernandes.org>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 rust-for-linux@vger.kernel.org, linux-media@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, rcu@vger.kernel.org
In-Reply-To: <20261222101534.620641-11-phasta@kernel.org>
References: <20261222101534.620641-2-phasta@kernel.org>
 <20261222101534.620641-11-phasta@kernel.org>
Date: Mon, 28 Dec 2026 14:12:47 -0300
Message-Id: <179847796789.342738.1121687614879735145.b4-review@b4>
X-Mailer: b4 0.15.2

On Tue, 22 Dec 2026 11:15:35 +0100, Philipp Stanner <phasta@kernel.org> wrote:
> The DRM subsystem now provides drm::JobQueue, a Rust dependency manager
> and load balancer for GPUs with firmware scheduling. Since it resides in
> the same problem space as drm_sched, it is reasonable to maintain it
> through a common entry.

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>

-- 
Best,
Daniel

