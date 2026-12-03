Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.95
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796264216;
	b=SZmLaz4PnPvqyVsssiWE2pxi8RcwwSSkmMDbYuTUnrQjVmPGv7at770gCO4JQqI5x66l
	 k8fCAj7x6+NPvcZoQY+6qvXHzBhDao2FY28yU3Rigocw08xUPdLCm6cbI5lL2Qr6ywjkG
	 YlF8t68KLUH28rbcwFPa5bGwuK2PP6+ACDgAuwXUI/kToxNlqWJub/X7REL3knbReHf3Q
	 NsHgnHTle+8I47GIRULN/x2LXk2xywzCZ1D5kHOd4YD1FFfX27xzJKgebCQ4uyvpnIIqX
	 zau/AaoYm+QgO6poVdGDBzmqXcLmKFqS7JHcrG0YuHMDSJRqpZ48wZ+ius8daN2tV2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264216;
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
	bh=rqsSLfsqs0pOX0kxCrh9SzzKyXN7w4TasyKyBP/1COY=;
	b=HhgLD3NMn8D4eE/RLGySz0XIIDaXheD4JT2ujiF37S8QNkGz5fttcdy9Wr3ezqiVI5Tk
	 xcJs0xaxihpjQ8YD5ozJqMl3U16A3xU8QAfjdk7MlioJh3BZ+jYYOboYHpFzd8DvKCLP0
	 HFJRUuI/OQUgwBiWolTEDIIjUmS5qAfvXVuIBJEdGY2T/rzwmnZwrEEaC+dw/C9Dk7SZ5
	 1N8+gLqfIyk25rndIvDW1ypkm0fJpOFISiO7e8Tl1pqnNmEHgVmIZs5VuWkyTf0lfWsqZ
	 MGhRFCFRcU+1iBvCb/QVzGfypH6DPzALiWZIlMJ4CzLt9rpKRqMf5YVoFGv50ru16gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vt.edu;
	spf=pass smtp.mailfrom=vt.edu;
	dkim=pass header.d=VirginiaTech.onmicrosoft.com header.i=@VirginiaTech.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-VirginiaTech-onmicrosoft-com header.b=s2fIU3Ii;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.95
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11022095.outbound.protection.outlook.com [52.101.48.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA6D606A322;
	Thu,  3 Dec 2026 02:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DA6D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=vt.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vt.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=VirginiaTech.onmicrosoft.com header.i=@VirginiaTech.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-VirginiaTech-onmicrosoft-com header.b=s2fIU3Ii
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nwSaD4SN5k6UH0lqxQccizuwXhvzK8G5tt+y5+TMHUW87YsNhghdWTCr9F29NiFzUm1eIi/tAqB+K7+8kzjiMTNiKHXGKMUo9ASJBBIKNlrDcNiVkIKwUsvJWCP5MOxU5svLASav0hHi7UdE3PiOdhcdNkTyJsRtFxesZm91CGxnicvLE3rF4v0up/d/xg+9VC1uQMAkd+ibRAjVu3b2j5lqC+ziN5oZrnojTh3BKHYRv84LXVun3NV3wZYN4JSaAHbyxe80Le0iGhPLrYCqv515IZ+MuCZUyB3rDGfMqgrr7a2qb7q98LYpbbo27281bNmXnlj/7yX3HNMg/Z0LYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=rqsSLfsqs0pOX0kxCrh9SzzKyXN7w4TasyKyBP/1COY=;
 b=EiMyizR9NaT+RX+fc/KC7uLN/Vh9qsdaFP/abMA+fZi0/TZD5ruYBb3SCNMJ9vzUot5NJhs7XiscULNOwLfmXqd8gaORhhdU/Mi0TThXzCe1d9anyhI41r/VOaqO8Uvs2CF/tRE7oBB+6KTj8R/bld57VzFjxpXwqYpUnseWAakKp1OHxAeDvuwk0Johd3lbvdUsrur2ZYGZTWsfTe5QehC2rsQCnEBdVbjoHyTVghmqy1fz0mxYexXAPE5r146yvj7FIbRN6PTODemKZTWNXSeP34cGHTIM2G0xiK8J4dqjghFEv1jxwaWDpxiy50DyUINT0keXfS6QLTGL8RuFvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vt.edu; dmarc=pass action=none header.from=vt.edu; dkim=pass
 header.d=vt.edu; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=VirginiaTech.onmicrosoft.com; s=selector1-VirginiaTech-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rqsSLfsqs0pOX0kxCrh9SzzKyXN7w4TasyKyBP/1COY=;
 b=s2fIU3Iijoi7jNHDOLKkI3y01qRNiOXRVnhv6ZWGgsv6RYyMTPLInuPYHm7h9qQW17Faz8GpHf+hXO436oQRj1yr/n0usBVCM/qVy35HKNt1E+3BvTwoPZh83a85bqEo5ImEvhOIXyUnioxUPjHWfDoLtBJAbxptE1VIw9Vs/78=
Received: from DM6PR05MB4137.namprd05.prod.outlook.com (2603:10b6:5:81::28) by
 SABPR05MB999134.namprd05.prod.outlook.com (2603:10b6:806:569::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 02:16:52 +0000
Received: from DM6PR05MB4137.namprd05.prod.outlook.com
 ([fe80::a6db:3b91:d780:cd9b]) by DM6PR05MB4137.namprd05.prod.outlook.com
 ([fe80::a6db:3b91:d780:cd9b%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 02:16:52 +0000
From: "Ravindran, Binoy" <binoy@vt.edu>
To: "paulmck@kernel.org" <paulmck@kernel.org>
CC: Frederic Weisbecker <frederic@kernel.org>, Neeraj Upadhyay
	<neeraj.upadhyay@kernel.org>, Joel Fernandes <joelagnelf@nvidia.com>, Josh
 Triplett <josh@joshtriplett.org>, Boqun Feng <boqun@kernel.org>, Uladzislau
 Rezki <urezki@gmail.com>, Steven Rostedt <rostedt@goodmis.org>, Mathieu
 Desnoyers <mathieu.desnoyers@efficios.com>, Lai Jiangshan
	<jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>, Josh Poimboeuf
	<jpoimboe@kernel.org>, Miroslav Benes <mbenes@suse.cz>, Petr Mladek
	<pmladek@suse.com>, Joe Lawrence <joe.lawrence@redhat.com>, Song Liu
	<song@kernel.org>, Ingo Molnar <mingo@kernel.org>, Jiri Kosina
	<jikos@kernel.org>, "rcu@vger.kernel.org" <rcu@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"live-patching@vger.kernel.org" <live-patching@vger.kernel.org>, Yafang Shao
	<laoar.shao@gmail.com>, "Shastri, Jaidev" <jaidevshastri@vt.edu>
Subject: Re: [PATCH v4 1/3] rcu-tasks: Add helpers to visit tasks on the exit
 lists
Thread-Topic: [PATCH v4 1/3] rcu-tasks: Add helpers to visit tasks on the exit
 lists
Thread-Index:
 AQHdfcUQnIWlHKLdE0+Y6XoN8dKWBLdG6O8AgAAHtTaAAB1WgIAARtsvgAAVAICAAeG/64AA6jiAgABl2cU=
Date: Thu, 3 Dec 2026 02:16:52 +0000
Message-ID:
 <DM6PR05MB4137D0C9F591C79FCA59F217D14B2@DM6PR05MB4137.namprd05.prod.outlook.com>
References: <20261126-klp-series-v3-v4-0-2ad73e9c9254@vt.edu>
 <20261126-klp-series-v3-v4-1-2ad73e9c9254@vt.edu>
 <9c5f9c77-95f9-4850-9355-13e9ac0ba6d4@paulmck-laptop>
 <DM6PR05MB41373C11AD718D6D353B5583D14E2@DM6PR05MB4137.namprd05.prod.outlook.com>
 <ea412dcb-b3e5-4a8e-841d-343699365b84@paulmck-laptop>
 <DM6PR05MB4137F26038663BCAF976D0A0D14D2@DM6PR05MB4137.namprd05.prod.outlook.com>
 <3c5f8fce-56e8-43e4-bbfe-4bd5eed706a1@paulmck-laptop>
 <DM6PR05MB41375F7AE7D930B15E2959C0D14C2@DM6PR05MB4137.namprd05.prod.outlook.com>
 <8d1e7bd5-57c8-40b3-b150-5bc9d2f4f589@paulmck-laptop>
In-Reply-To: <8d1e7bd5-57c8-40b3-b150-5bc9d2f4f589@paulmck-laptop>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vt.edu;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR05MB4137:EE_|SABPR05MB999134:EE_
x-ms-office365-filtering-correlation-id: 1b328c9f-2a87-4adc-712c-08df50e37ed1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|7416014|376014|786006|23010399003|1800799024|10070799003|4143699003|11063799006|22082099003|18002099003|56012099006|10067099003|261028144727099003|261026140227099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info:
 4wfpe8k+WMEn4nrRLNboHVF1lNv4DBbzlhQasfU5vfvpfPb2TlcCsnsT3N7M4DhFH67rFNIqSJVzLY3+9aDNoU17cyugULAuGOAaMKjJ2mxizL9Lv93wTpg6ojOuvvXxAR8Q3L/eEsL3dzPw1a9NkwFcp82MdBVNDdM19bUigCbDC/egJ+UZHkFdJelFZYhJOBrxiVooSZQYaxnoMyZ3xp65tmYZE3B1NCH+mdUZFUbDB7JLR8MpUcvV9Zr6FPsyrV8R65LhRwRnSuiHzTmiJI0J7tcT3hejwko58PqoVh9c5sqXg4rDICMgUJOj7TscYNME64GdhtZWS2UJmye230PJ78+ozfiVlnCIOLVmWO1+u+l3FhYXcERfeEYC0vBRCWeLzAN3aUNr158QN/Xk60umrbohAHBAv+lj5loX15+vm8uo5ZMmv06uf3gn5x5vMEq7FXHJJ92deaaaFVk9JnUa2DTmDTBKLqm8fc7nhgqV+pHGBCDzQQLjjQLoHYx8n3E+QbrB+oIyGA0hBytB7XhxsU7aVRSZPOaH0QQl/aWiOTztD5ey2WyonEhrlw+5GN4pFzXzUwFbBiE0FQyndp1aBmrPVZUVi2TYc2MsKtdkNWNtI222rvKhiKpZ4mL8a+1ptXQTv3/uQvqZxL/CrlpoQvw+2OBGHxlnr2enpYCQreWnosxAc/yDghT5tTKCA8utcmzcKnXdxKNMClky1rM5bxQdSMquihx8q94o/Nk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM6PR05MB4137.namprd05.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(786006)(23010399003)(1800799024)(10070799003)(4143699003)(11063799006)(22082099003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?TetkRNre/uQTEjNGDTmUe9dTxp3Yx8UyElK7Pte4776dtSbeSVfWWYbRbF?=
 =?iso-8859-1?Q?q2rMQnVZreaAtSOF3AcB7ibj8vt86niCuCfU34FO0yL23HAIn15AGGyjJS?=
 =?iso-8859-1?Q?6sAIdRAtl7O954HDO1YCGvKmbm1eGIdlYD8zbPept/0ODbFADucI/PZj2E?=
 =?iso-8859-1?Q?IpyvxTEEOIUV8zLMWamS+H6MhItsawsZC7tqy1YO9b3xkphGMwt5LOExyv?=
 =?iso-8859-1?Q?vnPQ/aPq5Kabzfj2Nb/KwmFfbMgox4+u0WZn/L5QbEq+1rKfwvyEPttVJb?=
 =?iso-8859-1?Q?R9koijKRl9QN1W9LASrOYVbmwFQuSQF5cvRKr9Z0OwimHYwRoJzmNSEl85?=
 =?iso-8859-1?Q?jDk3LdfTnUkXLyPKZAMqiMxowxQkiypiRa08OO4V9fbKxAUyRWmttPE7DI?=
 =?iso-8859-1?Q?JUfaijmne7Eej54B7HjOnmheRZDFOWFmi6q8nzSjtbvJtMLe6ihL45LPZ/?=
 =?iso-8859-1?Q?/Qfc6JkdOWLgLNc/YZzbxc3GsEy2T9Nr4CstByJvo/80p6CRbPN53jmHuD?=
 =?iso-8859-1?Q?r3GPRVRJMxnyy2cPCNchCKol4YdaUzF+909IetpDKnmjCZKtGDOaq8HqFf?=
 =?iso-8859-1?Q?g8acRYcduS1/tU2LPtJv5Hwo8AkGb3x9goofOQZSInnyczC84R5Y/cNdjc?=
 =?iso-8859-1?Q?+uCz6HL0L7cWFZx3SQLPXijj01XRyflTrI+dO2kWI+mowfX5cDSrsd8A8O?=
 =?iso-8859-1?Q?91JtrFZdTCTApQ4Ay7nh0Yyh9Piv9qN+LOfYjBZTBktGtg0wuzLOLZN8kL?=
 =?iso-8859-1?Q?9/W6md0h5DkGf03EEfzfGqcg+1JRqkj7uh8tIuQN8ZFLOjk2jUmTbhGIKH?=
 =?iso-8859-1?Q?DbWnnc+JaYp71zwrSWjQHUcbK8We/b3mtVPcN5Q8iBGsvZUVsMQHH6/Csw?=
 =?iso-8859-1?Q?k3AZKpN7vEA+HyIxRwSTKhvhh46ri8togOSj5d2YCCqUFsdHAm6Erlrsqi?=
 =?iso-8859-1?Q?QdbrudL7yMpHfYL4FejyF/p+wchGssTqn0obolSUaTItrhPEIR7H6ZWeIf?=
 =?iso-8859-1?Q?W6WsX2XGXEorJYMcvB0MTEkGxvY1CUS7MM2flyNoMNuuFiPInCVBVRUBfE?=
 =?iso-8859-1?Q?uiJk/lcSxPkGCesT9MHo44aeS3pjwtXosCqPOfP7UJ4G5mrdgYbCVKx2mE?=
 =?iso-8859-1?Q?LfRFGGF+HADLQQTNqNk2vkiqDgKmSaMWAEsGkCKirJ7Qfe+K4Z0uvWTZlo?=
 =?iso-8859-1?Q?vHUuJ8K72vVYomXITXdFXpHRqBEdRzzvuFrsRrc7giColNDOQYe0Lb6VN8?=
 =?iso-8859-1?Q?bcNyEMCzLHcWd/xbIzVSsevKAP0ruRqincbXn8/tAWZ+GITwBY0gkMJV36?=
 =?iso-8859-1?Q?ar8LEPnOoVxPAQd2Rwh12N/ITnFIIEdgqBTwfOl1T0EEwi+1m6m9oK3Izx?=
 =?iso-8859-1?Q?SUVpmkKRIkToyB+o0CMFPuQYXQjb300vIcPuPjeUvGdwUCECoTduICzcAV?=
 =?iso-8859-1?Q?V1btM5iHKp28f5EcF64x+WjiBMg6QbRKWE7gZeuJMJYue5v4AK0iFAoL9E?=
 =?iso-8859-1?Q?btq4HrrMM5y1othZ0Q1mu3oMjaZFPHaVMF3d1Y0JcBsufq61oXW3OyA6mv?=
 =?iso-8859-1?Q?0xkLybv2akXRHEFhOVYWC4WtzZ7DxKba6tS5C2PD7r0LBWRZNyEGNZnihw?=
 =?iso-8859-1?Q?5bAK7t1aDDHOBXu/nJY/M52Zr+TsnDxdJQwheY5uSXKMUoLDGkgG5Lpq2T?=
 =?iso-8859-1?Q?V/kcdXwoNvKncgakjqCdlVp6WrUABrnqNZ2cOcfbYFlfZd2Mzc2+fX2Ug8?=
 =?iso-8859-1?Q?ZO3R/5H5/fQrCrbdbnYqnbN9V7QmH5fLpuYdtlpAG1ZLReg3sWLAvu2P7B?=
 =?iso-8859-1?Q?zFJzZaH7ug=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b328c9f-2a87-4adc-712c-08df50e37ed1
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 02:16:52.5328
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 60956884-10ad-40fa-863d-4f32c1e3a37a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: JaW8FR01pvIGxu6h+f8V40riIm06+w253aJD0IXT6NQ5gL61jTOLgM/q0+3t5S4L
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SABPR05MB999134

=0A=
On Wed, Dec 02, 2026, Paul E. McKenney wrote:=0A=
> I very much like the SRCU approach:  About the same latencies in=0A=
> the common case, much less code, simpler code, no need to rework for=0A=
> CONFIG_PREEMPT_RT, less list walking, and the lists are traversed=0A=
> single-threaded.=0A=
=0A=
Thank you. I will rework the series around SRCU and post it as v5,=0A=
with the SRCU part credited to you. Unless the livepatch maintainers=0A=
would prefer otherwise, v5 will drop the exit-list walks entirely.=0A=
=0A=
Before posting, I will also test forced transitions and look at whether=0A=
a polled wait would avoid holding klp_mutex across synchronize_srcu().=0A=
=0A=
Thanks,=0A=
Binoy=0A=
=0A=
