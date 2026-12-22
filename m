Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944142;
	b=zCm5R9+hsmYyp2cNOfZoaklBRahMe3BREHdrb29oqa2b85g5madvV8+G7vLVvKVlEJJm
	 JkI+taVVjj6gldv+a2nHe+TumqOSOIKN9kimtOkle/yCjFUVDW56hHn+I1EQf29QySxAE
	 IxP2vzw4PajEfTDefe/M8qFxIS70/joGp4hU5QfMEbC/B4xVaCkq8WMrprG0qOPDqOs6C
	 e2WdXEA0KaJaGC5X7AfHBZD9qL+FMLd7+DJl+wYj7J4HOFTRw29Tc7y1d+rRhVOIIlWmu
	 G9UlyY+LiLh2j/1Lvgka9fNPhJon9ydX9WVoeQuA8cO4+M56MBwBZTs3AHBU+7qO1vQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944142;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=7Q55XUrzsnjhYZl3XHTkDfm8tFrhbYSH2t0QHDb8bs8=;
	b=NkEAnU6aWgwIc4XG7DSqKYI98eKgdMiegYP1lXuinuyoU98CzAG7Z3TiaCFuZGBSYD4J
	 kGgImp/QGuvLSvd/DOwr6aC19r0TePjH2gqKX+DEs6xqScmkVG+jzKo8LYlBqsgJfQbY2
	 GikK4A6dfHx2ui5h2g7UvcxBI2CWbnmUjD+RxHQs/Oi5MDQ1Pt3i0PVTnbpVCGIyHY9c1
	 e+As7kIRzsy89XHkpaMwasoKJLZxPtYN+g1nIlF3CcmT1HMUug7nq5pZNkg92jfcMOvEv
	 qikFeqHActIxhA0Pd3HW0+C+0723/t3iFGoz/U2Jj8AdakQL7wLP8jdOjqak0JGJrxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=xJC9A4Dn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.133
Received: from LO3P265CU004.outbound.protection.outlook.com (mail-uksouthazon11020133.outbound.protection.outlook.com [52.101.196.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 850DB606A31A;
	Tue, 22 Dec 2026 12:55:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 850DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=xJC9A4Dn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ip1hqcv/jZZjUKoU8OOkaRTA4pfe+ijIAw6qgdNIwrAj4irYV9IVEtGFeFWvDjm/YJklAkbEFZ9N1ofQovfHtJgwCmfdIYaVPPnth6nRyulD+IhBkcNbQC3HfS2hdS0FvzlBtssqeoRS/foT/TCD/EhCrIc4id9Bqbcunhr7/LUvOjP3p4d8ZCr5sUu5+kWqxRX1Omh8sUYMq10H3ZQ1G7fXMWhyC/0ympTkS/cZZ3d/TVxpK+YYAWnzUTuSwmAymR528LeAYHckv9qAtFeiSpJJ8qt/yjvL+S6SnAUrozTpgGC3mTVApyCZBO3JGjiB4JSFavxKJJC4FXp7biBA7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7Q55XUrzsnjhYZl3XHTkDfm8tFrhbYSH2t0QHDb8bs8=;
 b=w0PuGAbtQZstipUv0qwACugL3vGvxhX60jDBMQ65ScWf/U5+xaeWKQYbgVw85mO+xchfty/Cd+U1x7Tjt8NFjR1+2znSgWwFT9VpDZaWuJDMtaqAo2fz4x39TzKAFCwKCaOUKSntQ54dNIp8XF0QnK14YTtLQ6RIwulR5aH4QsbGsLG9/nhamlsfv93V7MBGXyRC9yTdzQZKs45GEhr0XwA1bgzfl8uOqZggQJDkx4CBbnsnFfM7vZW2UsNDDdcYcwaNPrSasUan4Ru+pAan1ZTRuAznzuswv7KPCfpknh4FlJ5/KV5ANAzcAhsacCZhGlIFmo+4S6F23KqyuOX9oQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7Q55XUrzsnjhYZl3XHTkDfm8tFrhbYSH2t0QHDb8bs8=;
 b=xJC9A4DnyequFjBYTJlymgvQcbMge8FbOdT1udFH0yyXFFf0jR16qT5VnuREI654qOwA4HbwTW+NblKFT81f5K4bdWC7X7THC3V6UG4KEka09EZW5yq4bd5lA16BVM2zVgFK57GOImmIj4q5aj0VdB0vfVIBWwKLilUjwljeUSQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO2P265MB2752.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:147::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.6; Tue, 22 Dec
 2026 12:55:38 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 12:55:37 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 12:55:36 +0000
Message-Id: <DNRA05UOKCJT.XYN6ZO8B6MAX@garyguo.net>
Cc: <rust-for-linux@vger.kernel.org>, <linux-media@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>, <rcu@vger.kernel.org>
Subject: Re: [PATCH v4 2/9] rust: DmaFence: Implement Deref for FenceContext
From: "Gary Guo" <gary@garyguo.net>
To: "Philipp Stanner" <phasta@kernel.org>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>,
 "Trevor Gross" <tmgross@umich.edu>, "Danilo Krummrich" <dakr@kernel.org>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, "Sumit Semwal"
 <sumit.semwal@linaro.org>, =?utf-8?q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, "Matthew Brost" <matthew.brost@intel.com>,
 "David Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>,
 "Paul E. McKenney" <paulmck@kernel.org>, "Frederic Weisbecker"
 <frederic@kernel.org>, "Neeraj Upadhyay" <neeraj.upadhyay@kernel.org>,
 "Joel Fernandes" <joelagnelf@nvidia.com>, "Josh Triplett"
 <josh@joshtriplett.org>, "Uladzislau Rezki" <urezki@gmail.com>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Mathieu Desnoyers"
 <mathieu.desnoyers@efficios.com>, "Lai Jiangshan" <jiangshanlai@gmail.com>,
 "Zqiang" <qiang.zhang@linux.dev>, "Lyude Paul" <lyude@redhat.com>, "Joel
 Fernandes (NVIDIA)" <joel@joelfernandes.org>, "Boris Brezillon"
 <boris.brezillon@collabora.com>
X-Mailer: aerc 0.22.0
References: <20261222101534.620641-2-phasta@kernel.org>
 <20261222101534.620641-4-phasta@kernel.org>
In-Reply-To: <20261222101534.620641-4-phasta@kernel.org>
X-ClientProxiedBy: LO4P123CA0603.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:295::19) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO2P265MB2752:EE_
X-MS-Office365-Filtering-Correlation-Id: cacfa8f4-7312-43db-70ff-08df602ae02e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|10070799003|18002099003|22082099003|921020|10067099003|56012099006|261102123227099003|261009223027099003|261021121427099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	wxBXwUs1uRS0tbrSSih+3SwvaNvq7m1okPeVS+Gf3oSGC1s0EQM7mIsZ0wzgIPFcPnD6J2HrG8VdchuFzOUVHHrhTBE4wWO03PGzcKpQXrhF16I/r1SOzl6Srdyhk4wQQEt+syTBtPG5CYxlp/DkOD8RGwTUKqE+FHIkjtTDiOTvvTaCABqOdTIJCsa9rtOULticKHc23HSsOgXeanZt3T6ckHXCkvRoxh4DnJJza4Q4iVH5LJlXj4/O1agZnuDlSaugkpu5zsqsLYrnKCECc/hUE8x4It+liaslck3+FnXdYzpXclUUzyVk0HVO1soLRixiviDpHQeHgkWKKNm0BDOYuJ4QexPX9LzuuBw8Vm+myxHSD+iL/eR/tCYJNzLgfdHqXgFXnU1zVF6HbDRdiuYXYokw5CdxUjYv0caPQ+dnns3XV6si1SpYgqP9WLdddWozmRSOaeiYzAdKmviT93RJ0UCcNwXLuilCA9WB7Sy+89qcu2E/xSEs8yfwkxpG8wEIAQhbYwy7DzqBWitYGfM5xauSNfLj+a/HeDnJ99oDees5DQU1q1H2f3v0arMwlY5mQ/ZUWFRxP7EVpcv7qcA67SSWdkSLCTHjxGWNZ0VFnYZGT+b+Z0GPPe2XDIYrnKugA4Dzll8cT5zDdRlBtjn+6VY/ZfZ+JZkDJnabGtmwKRRMlmbNFlzODuWmTnxBUOkaO4Jm/OjPPuZwuOTcYQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(10070799003)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261102123227099003)(261009223027099003)(261021121427099003)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?V1hwYm0yQXpmU3dqZ3R6dm8wRU1wYkJsN1JwVHIyM3JWYU9vZ3hRNUtlMm9E?=
 =?utf-8?B?VXZWZzZoTVE3Y2wzTXFCZUcrRXhadWtacXZRdjhGLysyNmFWVVB6VldqMG93?=
 =?utf-8?B?THVMcnFWZHlBNG42OWxpRkE5R3lTMFRsVjFTNUx6RkxISFJjTVZYSk0yRVpl?=
 =?utf-8?B?dG9JOUJtRXc5SXVHS0lVZkt1US9PRXVPblNublVyRzN0VS9XbnlMdWFpRnpu?=
 =?utf-8?B?RHNIR2c0MzB5N1Y5TU9oc1R4aytSdmY0MTJLaXkxV3hDbndOMHBBSTM0RTRn?=
 =?utf-8?B?WldCQjRRSzVRN1AzUGh5eGVnQWwwUEZHRW4xQVpNaElVMWUzRWpKUzZjWE4r?=
 =?utf-8?B?Q1pmalY0dytvL2pMSEV6RHRRd0NQUjNhSkpiUFlWM1lkc0I0WmtDTmZBeHdp?=
 =?utf-8?B?RE9aY2huVGMyT0R4bjcycUIxMWtzQW5idnArc0tLQmxka3FIMDRWdURleURD?=
 =?utf-8?B?czNxU2Y4OWZTdk1TWUVzN1h2V2hQRStBaStnZGEwRmZpTHRoeVBHZjVWTndM?=
 =?utf-8?B?RTBMY3NGMWlKd1BDV3hjNTN4WVRRYjhNMWkvQ29tLyt1ZStDTTZoUVViZ0xn?=
 =?utf-8?B?bDFKVGNkTHJZNTNYYmlZNFUvYkJISzhVZXZTdEtnQWxRWUR1TExKK1o2L3BM?=
 =?utf-8?B?eEJDbWk4b0Z4enNRNGg5R3ZUcGkxQVh2TFBZR2dQNk5wd0NCcXJUVjNBY0kr?=
 =?utf-8?B?dFI1S0J2ZnBud0lBczUxTVdDSzVqZis0eE51U0krRmYxN2t1TFl3dXNXUVZk?=
 =?utf-8?B?T0JKSFBHdXVnNnowNnNwM01pVzJidGZTOWt1b0FZVW1zL1FFL1hJbktGRXpt?=
 =?utf-8?B?azBjWnc1ZXdTdDExaHM4djU2OFZSb0JQUDNkSExRY2FPOVljU21mTjdsWDZW?=
 =?utf-8?B?eWZ5cCsvYUJyOWc0aGIzRTkxZW9yNzZHc0hJWmEwZkdIM0ZoLzh5aVIzQlBD?=
 =?utf-8?B?ZFhiRHNvVmYxSlExZUNRV05mWjRBVXlqaCtFK3ZtZHdkWHZjcldOTFJkZy85?=
 =?utf-8?B?YUZtTGpIbXQvTVprcUQzQmhuTHhWTFcrYStsTUlFeDZtS0ptQXJmZGphaTJp?=
 =?utf-8?B?WUJDK05mZUZMS0M2VlJWSXJzakpVQlFMZ2w1U3I1dGJKUHVKMTcxb2JvSG8r?=
 =?utf-8?B?UndnMDJjaldIOEFHTlJXZ2crcUVaN2xrYXlUM0k0amg0dEtMQnRaTzl4WGFJ?=
 =?utf-8?B?bk44eUN2TEdDaDhIbEZ4aEVQcllYenkvdEhjb3M4S1FoQVJienlhNEdFRTRD?=
 =?utf-8?B?OWRXS25LNzFpbldML3gvc1cybnJZS2pRdjNIZ2RaTlF2TDl5TE96cGZXUWlD?=
 =?utf-8?B?aGc4VFFHYmx0bzNWa0pJdnB3bjgxSS9zWGV1c3lhR1RqTVUvTXR2aHF4eHo1?=
 =?utf-8?B?MnVMM2p2eXI4TGpLRjVZVklYUXlEUlVQU05leTdYWC9VV01CTVFxYlMvNUY1?=
 =?utf-8?B?M2lFZXMrNWwwVXlrNVNxNHJNN0JLdlJVQkZWSFpMeng5OUNvTWNOOEVwQ1R2?=
 =?utf-8?B?clJ1V0k3RU5GaThlNWg1c3A5MWI4cDNCWUZ3aGYyNmlsTFRneEJmSWE0MFkx?=
 =?utf-8?B?alUxSWYrTHlzY2VkcGg2L2kyUEJjQVhqUUpvSzNrU3JWNGZKTFRQN3cwbjdJ?=
 =?utf-8?B?T1VkVmYvcjFmT1ZWVitvbTlIUVo1RUd0S2lJcE01ZGJvaFBPTE8yVi9oZ0JW?=
 =?utf-8?B?d1lKSk11SmM1Q3Y0RmFQMWE1V2l3RW1UL2ZKOGorS0F0SHdKRExmdFk4SGp2?=
 =?utf-8?B?eDN3S29CQU5ZY2tMZDY0RDJuVXNadU5tRExPaTk5SU1EV0RSSjVlQWZGUlo0?=
 =?utf-8?B?bm1SRUhiOXEvWUJmMWRPYVpPbFdzaUxOeStsVjFXcDVYU2czeU5vUHl6TVJB?=
 =?utf-8?B?dm0vV1JVMkZCZEdqQnBtWkhWN3BzSnhHbjlHck9CV0lrQnBTTjh3djZUbnlW?=
 =?utf-8?B?TTFKbHN3SzVoTmlmREJTSTJLSmZZcUw2Q1dlMXdhdVJVakNndmZCZjlPdkxD?=
 =?utf-8?B?Nm04eHg1YVdqUDExWTRvK0w2cUw2VlhBakZTZ1hXVEdBa244Yy96OWxhckpU?=
 =?utf-8?B?anpBNFpZaHNXbWdZRVoraWxxU0RadWpJZEx2TXVwT0JCVkx6YkdBQzNpSkla?=
 =?utf-8?B?R1J6OUZZbG5EMHdmUWtDcGFDUWtRWUZZNXBoaGp5TjFPdlpvb2QraHhSa29w?=
 =?utf-8?B?TWI1YXQ5cGlUeXAzZVJWRC9YUXdQeC9Rd3FkZGpBdkhDdTBiUkpqOS8vaUQx?=
 =?utf-8?B?a2hDY3R0bVNQaTlpTGxLYXc0ZWZaY29nZ01YTHR6WWdVMWpXb2RCZ2ZHSEU3?=
 =?utf-8?B?OFV4aGQzNWg3R2lQTmp0azArUzhoTlR1bkE1b1RPbU13Szdjek1NUT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: cacfa8f4-7312-43db-70ff-08df602ae02e
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 12:55:37.7232
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0hbUaDaP1opxPEkn92lhj8AvXOCM4OChiu04phKR6yyg0JbF+x/+/DitiIq8CJ/TLV0Pak5AaPbw5MMBGuknlQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO2P265MB2752

On Tue Dec 22, 2026 at 10:15 AM GMT, Philipp Stanner wrote:
> A FenceContext carries data, which the user should be able to access.
>=20
> Implement Deref for FenceContext.
>=20
> Signed-off-by: Philipp Stanner <phasta@kernel.org>

Reviewed-by: Gary Guo <gary@garyguo.net>

> ---
>  rust/kernel/dma_buf/dma_fence.rs | 9 +++++++++
>  1 file changed, 9 insertions(+)

