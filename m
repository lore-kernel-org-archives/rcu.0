Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.96
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796517544;
	b=SFLmgQnfrs9G+64hQ9ahCA61mMCvMpBbWLazd2n0Kj0VIeDFKm1Bakpnuet4xdhaMqrY
	 CH/yfZTQypzci5F9KcMWJzb3WjykcN1Y2gNJSTGDRbH684qVtUgLR4mQIaJiLlVLo+S5b
	 OTHvOrUG7ynOxf2HespiDW4//AfBmRn4OOR9o89YmbkhX8RkSDMcS/dL0k4m3JVsNlS3l
	 iXtRw6VtSqxWI+iq0vxMmjZ/61+4Hpyx3O/EeeSUgJm/CWRP/k9Vxiu9RrwAm314mmn/q
	 ZLrK7k/xP+aJtBnb/KOv59CBW76ZzeA4/yekRFSNSN8OZS3JqTECTHyB14m/qUDUDyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796517544;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=muw0mlgz4LtSuOtijfwPiNGe8/zpsQFaGXFTi2IdIiQ=;
	b=thTbSuEKqyYkqf2QzxLyIioEZJlkQZZC5d0fGG3DQzJy4cWj9JhGZOY5kx8Oh0eUjAen
	 b7GWQM5jS8khTkF/nfmsTjuakARLT6SFwiFj2d9oD9koiBt8TrMaK9pOXikmm4Jd9ypsD
	 D1qUyyb5FEzPXZapIQGbucXSYtiNiciiHQLBPh0LmxXQuHAMC7zV9k9hIzbCCgJLVCpU9
	 TeSmwc6qeOeI4CGFwm0i3zjuXVp2tk62/YQua5E789zsz5UUxCt0Ja0+vXgoxyL3wnrGS
	 NWb8pUMgUQYhPuNnnk5w7mTgyDA8lssxOCdZztI0m9mZz7bfdYtTJpPUV0ssnSVvl4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vt.edu;
	spf=pass smtp.mailfrom=vt.edu;
	dkim=pass header.d=VirginiaTech.onmicrosoft.com header.i=@VirginiaTech.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-VirginiaTech-onmicrosoft-com header.b=ZxqRyqkm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.96
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11022096.outbound.protection.outlook.com [52.101.53.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF9A606A31F;
	Sun,  6 Dec 2026 00:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BF9A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=vt.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vt.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=VirginiaTech.onmicrosoft.com header.i=@VirginiaTech.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-VirginiaTech-onmicrosoft-com header.b=ZxqRyqkm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y5X84c9QJNFPTcVuJtnpRmMnPmRSMuf/xAD+c1MRk/or/jqAxEj2q+PD6lISD/AN9rAN2YtiXiby6DEMjxWTpb93Hk2E3LvxDHAP9m1zPeDkDcOwNGP7FJCb+EbKf30fR9Vjh0nppB+Dsr9io2bULKP3aULrPJ+yGO0y0S7Jb0LncQRgCEvcJxmFXczdjZKIQTapXp94Ed9Vpn3fPMouTG5QPSseN0J4HQQLUHAvdmDmH3Eq7T7zxIYcDztwb0HcNUkT+IJ5ZLpztCA+09Kv1Z5smEuGqicdCpBdna3iz1hFLpDXKomPqWPuvnw2UM4NT6FduRrG9s3vvRo/Zi4uVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=muw0mlgz4LtSuOtijfwPiNGe8/zpsQFaGXFTi2IdIiQ=;
 b=V2DN4kzUUf2lEHmReTnnWWCAzfWkaD57juozquhnBziKgGJA4GVfc0xlRHk+B1kG4ygo9+nbZDD87zZb1S+7vBOUzPxVXDYv0QA6CtmVJaSyeZiVZn6FYLRcxyPj98B/Uo/+uGoCef+d62R4x11cPW6Mx1/7ofkRhcWNZDS0BIawFTLUn8lQyOPT8/rKZ47QnZ3VuHyboMVoWekFLIJPloZdBGf6DknOgknvGhGQpvO1X3Ow4T9awBUtU/kkGdjtuCgyGfSHYeG68jeoYWMmgVaHtCnA6CSuvF4TRWToYL9eRiLAaKBR8tKojZc/dIHnTZ+TcVsHl0a/mjbvTaBuqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vt.edu; dmarc=pass action=none header.from=vt.edu; dkim=pass
 header.d=vt.edu; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=VirginiaTech.onmicrosoft.com; s=selector1-VirginiaTech-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=muw0mlgz4LtSuOtijfwPiNGe8/zpsQFaGXFTi2IdIiQ=;
 b=ZxqRyqkmLF9Tt7HNUVD48YAzigj2hTNF9Qefw2mDlaypAXvmMJDYHRp5hhLZFQMitpBAcxB/iDSDXqWkMXe5yjNor9fnN7jNuRcyXYOQYgTlVdg5BEU5AcDdpCIWfTEzukZTEbWPyGuN7FddJArGLq3VCbxompbbVNst6doVrts=
Received: from DM6PR05MB4137.namprd05.prod.outlook.com (2603:10b6:5:81::28) by
 PH0PR05MB998718.namprd05.prod.outlook.com (2603:10b6:510:396::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sun, 6 Dec
 2026 00:39:00 +0000
Received: from DM6PR05MB4137.namprd05.prod.outlook.com
 ([fe80::a6db:3b91:d780:cd9b]) by DM6PR05MB4137.namprd05.prod.outlook.com
 ([fe80::a6db:3b91:d780:cd9b%5]) with mapi id 15.21.0688.009; Sun, 6 Dec 2026
 00:39:00 +0000
From: "Ravindran, Binoy" <binoy@vt.edu>
To: "Paul E. McKenney" <paulmck@kernel.org>, Frederic Weisbecker
	<frederic@kernel.org>, Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, Joel
 Fernandes <joelagnelf@nvidia.com>, Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>, Steven
 Rostedt <rostedt@goodmis.org>, Mathieu Desnoyers
	<mathieu.desnoyers@efficios.com>, Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>, Josh Poimboeuf <jpoimboe@kernel.org>,
	Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>, Joe Lawrence
	<joe.lawrence@redhat.com>, Song Liu <song@kernel.org>, Ingo Molnar
	<mingo@kernel.org>, Jiri Kosina <jikos@kernel.org>, Ingo Molnar
	<mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Juri Lelli
	<juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, K
 Prateek Nayak <kprateek.nayak@amd.com>
CC: "rcu@vger.kernel.org" <rcu@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"live-patching@vger.kernel.org" <live-patching@vger.kernel.org>, Yafang Shao
	<laoar.shao@gmail.com>, "Shastri, Jaidev" <jaidevshastri@vt.edu>
Subject: Re: [PATCH v5 0/4] livepatch: Do not lose exiting tasks during a
 transition
Thread-Topic: [PATCH v5 0/4] livepatch: Do not lose exiting tasks during a
 transition
Thread-Index: AQHdhOPCgJ6g098WBk65GRemfWJ7u7dPJN55
Date: Sun, 6 Dec 2026 00:39:00 +0000
Message-ID:
 <DM6PR05MB41371A1BFBD56403DAED3F46D1482@DM6PR05MB4137.namprd05.prod.outlook.com>
References: <20261205-klp-series-v3-v5-0-3d60c8ea9316@vt.edu>
In-Reply-To: <20261205-klp-series-v3-v5-0-3d60c8ea9316@vt.edu>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vt.edu;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR05MB4137:EE_|PH0PR05MB998718:EE_
x-ms-office365-filtering-correlation-id: a07fb983-4461-4f71-e280-08df53315210
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|786006|10070799003|366016|23010399003|1800799024|376014|7416014|921020|10067099003|261026140227099003|56012099006|261021123027099003|261026121527099003|261022075727099003|261022105027099003|261028144727099003|18002099003|22082099003|38070700021|11063799006;
x-microsoft-antispam-message-info:
 uD5oQrgLTBf1CmVkGWRYykHd0bzPHIxgFXPmEL56Lx6aWADlyxq7V4mUXA3mEN5cDpLaOQ3ZvO9u0IwI6xAHSyEhFOQqaz7qrADm1eUUWQPSL+Ta0oyxdcseZV09hdVAGRXQrOwxbO2lxTbyFOkunIrVJTYMv4cHkiIJ4Xaj2Zt3DH7spKr711/ly0V+cvNiFOmI7u0thQLm1jPLyNyTNdi0BRkEK9Vz75e5ng6jeC8PJyuZ+q9g4vETni+1i9m2UFSTKE3agvmRUNDi7v/JC7l7XFRfTGlLvZHPGeOtea8D9A5oaCPX3yPswl9f+oUjJ1x5eJoHsAyiKDoniNn7KzGFD/K02dqTxop5jEFZ2a0TNxD8Kuyy0Be34EPe+wJnca1xKORXaudUo9x/EAdtnKzkRJ0V3ZIc9y8i21N5icIvw8u63ixha7l6qB1A+FywmpnjezCJJEosIROuvY1PDfjyo5W2DX4ofPaAjpQZZs26/WKc+rFg2UyPjvh8GWd1ir2eb/oMCepahVq57C4hhZLC2W/EfgBMpiocP6Ck0qOaZcjAbgyszYk3qL0fMDN0rXTu3sMnZOtDdc7rRRWd8nZmSNk3YzGYquK/tUS5TurG99FqeiGQbXstTBPfivjuLM7wZenXi9D/+W4+CFGB6PUvDrGWqnshP7hMlUeecE1tLK4T9fgc3VXabfdnbX8os64ivJY0FKXojPUlnxDWTd/jFFct2mMS+S+4DSYf1x1GBjFCGop0ECcOF1XOHtls
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM6PR05MB4137.namprd05.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(786006)(10070799003)(366016)(23010399003)(1800799024)(376014)(7416014)(921020)(10067099003)(261026140227099003)(56012099006)(261021123027099003)(261026121527099003)(261022075727099003)(261022105027099003)(261028144727099003)(18002099003)(22082099003)(38070700021)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?fMZDhQe4YtUHdg7cEdc/Ya/7N5V4+j6N2MDq3/b7igLwRSpmgULANpwRTy?=
 =?iso-8859-1?Q?7xv8UKCyOL/aBdRaLGP1S9vYC/k8bi4istghfb6qAhVmEci+nK7LgzsB3u?=
 =?iso-8859-1?Q?ibE18sHTZ1boB1XToNfM0i4uZua0wcpLWsMLYUuVvTs9+Yn4LHoq7/4ttA?=
 =?iso-8859-1?Q?ql8Mf2BfKzYK8tWpxB7uhcPUwvGdyvOJu1ZsbFIFyqSfuFqaXxkS9iwXN8?=
 =?iso-8859-1?Q?kahLLCu+Ul5/CMkVCx0n3BsmbInIlGsrCVdfMQMIYh2rT0SmMAmlfVXlAX?=
 =?iso-8859-1?Q?2WTDzl2iqfmLBskilIMt0bXT1CSmGUBOdAP9IgEvAu0eD1YfX7v3829O1n?=
 =?iso-8859-1?Q?K/h7w6TAqTNQ8Fbq2lAww5oGrOyupMbzip86RbFh+uhihVG9BI+owkzmp8?=
 =?iso-8859-1?Q?f+DYdq4r46Bpz5fqKjZy1pzlOmEItVQEr0Lu3aLtonsbjQ8pm+Mm+xfb4g?=
 =?iso-8859-1?Q?NFHNlF07v6rj6XoABWq7VWiFNh09FTUrpFiHq/0D56UTG9Pbrcd6ZAM/Kd?=
 =?iso-8859-1?Q?NC5Fbd/s4jHDZYGOwiWHVGcOJhlUcsagGgmAMDTBZUyEWhv8SGv7OLMteo?=
 =?iso-8859-1?Q?rKbEVAbn/VaopIGPdTXWID3+4UiZWzLU2VDheYdBY637QoB8nZSYtQau4G?=
 =?iso-8859-1?Q?JdAobWmuYZPGospvPD+bN5C3RwAe7zQY52oTRbBeTF6qjLv/jqMU3nDom9?=
 =?iso-8859-1?Q?81HvqUMxevPn5jrGZ6K1IHGt5ra3R9Iw1tIU7Deqgp0PIiBYL3q9v8WpNb?=
 =?iso-8859-1?Q?N49e27AT1BrrzCbM6SZ/pHgVCaeMOmp+MfNUbxYMQ53XKBCAjXNIqrzJjZ?=
 =?iso-8859-1?Q?FYNa7sV8yD+btYB/+JnSiGkFBog786ADwE9SzrdyT1qdf4IqWIbwxMtZz/?=
 =?iso-8859-1?Q?E4cw8YfkWvPg6MzzADgAw8NWQGx07pwlV5zUTp9MV9uFN+fuSDEOGekJ/D?=
 =?iso-8859-1?Q?fIXPsZfyLwq7p3LP8qSGXLP4WRpd/SMlHHb+66sJkHLASqhQMIo/xrJ+cG?=
 =?iso-8859-1?Q?KR+QKm6gifH90ZMZJEXCGV9nIJBGu2/pmoA/V1P7GaeknOOUc0laejdLBR?=
 =?iso-8859-1?Q?X748deEIkm/YXiFMhqlOKceRFjCMJhzwMivv+Ei2V8ejFRWaZSoORNkaVv?=
 =?iso-8859-1?Q?N/1V+V8pwDdocnteAR0nFOyPE/Q512KEPhCqNguzUe5jvcgRHDEkyEJRa8?=
 =?iso-8859-1?Q?aq/Z0UYFneIVv0+lJL6dz1TvI6OB1jg1Vkqj21jnrfn1jpAOsen5uop+SR?=
 =?iso-8859-1?Q?bJELycxETQwllHmG+Bz15Q+7pMg1HLpA01Ixq9Mk4n2Xx2kOTyC6cljRiA?=
 =?iso-8859-1?Q?FnLciL4wdKz8TlXu5R4tfIFslSiFq7INeEL4B78UEgqRraYEbjgvkxKTiI?=
 =?iso-8859-1?Q?t6si37ieeGWkS4Y64Z2/uC5PnWysPSs/7S2Hu3Fn+mHBaGFpQ4lmQ6/gzZ?=
 =?iso-8859-1?Q?Qv4rn7np0fm2qEdv9/aY8LjkiapW3i8czBsvYFWcsbZlc3g6fVA/WsyyXp?=
 =?iso-8859-1?Q?diFk+sA/RuHm1hzAP51WfYgt314rNqhjezR7xpymX4tZb+f7UEf40mPFKI?=
 =?iso-8859-1?Q?3c8eKK9gPjgQ9TzdsPMlI/kuNyOr88le+mAsd4baeI4eVhYkzi/pO+W/Mx?=
 =?iso-8859-1?Q?K1IkmlBcaJhMX/OakH9chMIrqQANUJ6Hjw7QmoMemygu97yCEnvjGtYyai?=
 =?iso-8859-1?Q?kYGu1uJKrrvOTYPHOIbUPtiEjaaefZGSe7Hnt77jRBMEVSnJWzaGBVEiqs?=
 =?iso-8859-1?Q?eB2d8rnsoluCzJJtl+9PrhEzfdZs9bbmKcHsInZmsD1vZZ?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: vt.edu
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR05MB4137.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a07fb983-4461-4f71-e280-08df53315210
X-MS-Exchange-CrossTenant-originalarrivaltime: 06 Dec 2026 00:39:00.4451
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 60956884-10ad-40fa-863d-4f32c1e3a37a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kPXRFgNI+28fXn+CA/1Q/cdjZEusCs+iwHSc5nrJsatHVaZaW1JbjfdkGwpvBkUw
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR05MB998718

=0A=
On Sat, Dec 05, 2026 at 01:08:47PM -0500, Binoy Ravindran wrote:=0A=
> The SRCU wait covers every task in the exit window, whether or not it=0A=
> runs patched code, so a slow exit delays the transition by its length.=0A=
> The wait at init holds klp_mutex, and a task stuck in the window could=0A=
> make it last indefinitely.=0A=
=0A=
Sashiko pointed out that this is worse than I wrote: a task can pin the=0A=
window on purpose. In a new PID namespace, fork PID 1 and PID 2. Let=0A=
PID 2 exit, and never reap it from its parent, which is outside the=0A=
namespace. Then kill PID 1. PID 1 sleeps in zap_pid_ns_processes(),=0A=
after exit_tasks_rcu_start(), until PID 2 is reaped. Where unprivileged=0A=
user namespaces are allowed, this needs no privilege.=0A=
=0A=
I reproduced it on v7.4-rc2 under KVM, with a livepatch that does not=0A=
touch the exit path. With the window pinned, insmod on v5 blocked in=0A=
klp_init_transition() for 60 s, until it was killed, in all 9 runs. In=0A=
3 of them, an unprivileged user pinned the window from a user and PID=0A=
namespace. In the other 6, root pinned it from a PID namespace. With=0A=
the window pinned by root, 6 runs per kernel:=0A=
=0A=
  exit-list walk:  enabled in 0.10-1.83 s, disabled in 1.01-1.92 s=0A=
  no fix:          enabled in 0.10-1.83 s, disabled in 0.21-1.92 s=0A=
=0A=
The reproducer is a short C program, and I can post it.=0A=
=0A=
This is the same kind of problem that 1612160b9127 ("rcu-tasks:=0A=
Eliminate deadlocks involving do_exit() and RCU tasks") removed from=0A=
RCU Tasks, by replacing this SRCU read side with the exit lists. The=0A=
exit-list walk, as in v4, does not have it: the pinned task's stack=0A=
holds no patched function, so it switches like any other sleeping task.=0A=
A livepatch that replaces do_exit() itself still waits for that task,=0A=
which is correct, and can be forced.=0A=
=0A=
Paul, I know you preferred SRCU for its simpler code. Unless you see a=0A=
way around this, I plan to go back to the exit-list walk in v6, which=0A=
also visits the exiting tasks at init, and to address the other review=0A=
comments on v5. Does that sound right to you?=0A=
=0A=
Thanks,=0A=
Binoy=0A=
=0A=
