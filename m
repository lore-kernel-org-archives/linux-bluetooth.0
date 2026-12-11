Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.39.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796998848;
	b=IKrPQK1zNYX8y6OKmyKfabG6AGrygPhg82NMUzv7Z0o/6hdSNNB3VWaO6YfGtx4H6BJL
	 7Zy5XEYYXgIEPjibyDBWwSzobv/SrBpI9DSWURo6JWbX9ljD9Tn+XVEb1rgzzllOczmKx
	 0FenS+1kzNxB0j1nEagnigRJgxR3tAaaEvEBZN+IGw4JUhscMc8AiA0/z+kgvqMi+8nMX
	 UPQGijAMzoY/SBTYk0h0cOciJdaN3XOkXw1sxRZuf+deU1PJpSde0jiy/4xLyIz78R5Gz
	 acWMShnt2sPCoEhOek1sJOupr70qvR9/bROG+3GeZCodcB3yvKbTbEP2tmJP6uUy0ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998848;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=t2RoOpR9uceWScPE1ASCabmOMGpHMzm3BU+CB/ti8xU=;
	b=Wj1AGnUrnNNwCaYr6arjb6xW44VtClqimd8PfQhDZbrCKTkZEZQjhevpGiWGZr+ivp2u
	 X7yEt0L1MTAQ4PqTBYCc9yXE7ycqyvhGX+UiRTIZUvqPqF29xsRtoBSyaPSrzON/ASckq
	 ERCHtKMVNSH6nK0jBh6U6soCXzrljOfA+0/JSberO1HpfKgY8PqfL2z6wuBdJpEt6DNxM
	 ZKzJuJWt2SEVaBnu60u8Ta2G140wdOgTPLkfGzmomuVHWpDkjzbWuVTWytuiciNB9CC/S
	 VCjDFVi5UU1XzL5UfTYDCHiQxIu7rcSN+6fStGqHVtT9uUUY3fJgo7LAuruzIuUFzOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=omoRbkxX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.39.35
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazolkn19011035.outbound.protection.outlook.com [52.103.39.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F991606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 14:20:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F991606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=omoRbkxX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GKTQaDp7y4WjF5bpOjPk8KTmsc4hnBsHwMn99yejS8/pddmiuE7DMHO9lG2gq7+lDFc/moXHuT/BVfOULspuyAeRnxQUaW2oIpLS0qpNh0Txl6tMlOcyi/mbtMg4x4D57PjqFUtrhAtwKYjkQuQyLK/pxNQvDd1zK7FOZ0BCPBMg3ClGDimWjTUOvCyzaryqLg0oQKQt5DHRYzkNkmfEpMz8QPmK6Sk7RnfpmawuyZInG4hhuADLpCUakxc3f2iXDRmMEV3dGXGk9m6bWzvadaKqNbpN3tBFpK4uL9BVTdlvjmcwN+yJKEJuvGEnEZBl9/J3nwl5cHKynAl5hRhitA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t2RoOpR9uceWScPE1ASCabmOMGpHMzm3BU+CB/ti8xU=;
 b=GqdsxhTqidPy9BYAKkoKKIY4SF7I2tL2kSUCQpiJni+NW98CJwOiHqM6S08cBx4lmSrYinP2mbOU5Iym0RHK4LHXjbvTJw2g+D726MjgZDTzjtaGiZj9Y43IxM4u0yoLC+6E+hM+8xANLOwOA4Ed3qUE6C/dK7jo8bVjOUPfQ6qsBlxC7gKbqdnAoAlucGPPOWBz/I+tDQGxBrwSJgt/UWvo9BStI0zN27LHlrFmU/rID9zPovoaJ7lXPvf1GoNvuLUFoLP7ux9yTZGL+xU/1CnUJWT6tKjDvMlb4EjkeotsFA5hB/V+uhDhdCRdELdtWC1IU85im5U+fyRX1knzyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t2RoOpR9uceWScPE1ASCabmOMGpHMzm3BU+CB/ti8xU=;
 b=omoRbkxXc8HBIHMuwD2kUnq3HNaWozRi+1IlswvYJblIfpDLaeXCBbBuFLQSLuVFHLN3d7sZS9oE7hYgfO0xrK4xOZsUQa3498BFjWa1ZnP9l2otTSWocHmsmhbM15RUDJct4SRah5DR3DVU0aIVj9qXR7+6EJg+oYiazRNCqzX4YvKxZ9xjo1OTsj9xMZ+XK76jjHqbbJF0F23JJeZO9K955PCFCbR1O1dR/Z+YBIG+dXW25gMKg+V3CJx+SfJMko2graXsVB3ftcIVitNVH6E12ehnZQdLypcRw+jo6xSlzVO4yeBQAZPHZdZqU/rkT3JH65vo4W8vNOpVEZmmCg==
Received: from FRWP193MB2760.EURP193.PROD.OUTLOOK.COM (2603:10a6:d10:182::12)
 by AM8P193MB0914.EURP193.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec 2026
 14:20:45 +0000
Received: from FRWP193MB2760.EURP193.PROD.OUTLOOK.COM
 ([fe80::5b3:7dc9:dfe0:e7e2]) by FRWP193MB2760.EURP193.PROD.OUTLOOK.COM
 ([fe80::5b3:7dc9:dfe0:e7e2%4]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 14:20:45 +0000
From: William Burton <will.burton.linux@outlook.com>
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com
Subject: [PATCH 0/3] Bluetooth: RFCOMM: bound negotiated and received frames
Date: Fri, 11 Dec 2026 14:20:34 +0000
Message-ID:
 <FRWP193MB2760AFCC2DF6FD8AF6A94C64A2532@FRWP193MB2760.EURP193.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1.windows.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0386.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:399::18) To FRWP193MB2760.EURP193.PROD.OUTLOOK.COM
 (2603:10a6:d10:182::12)
X-Microsoft-Original-Message-ID:
 <20261211142037.19-1-will.burton.linux@outlook.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: FRWP193MB2760:EE_|AM8P193MB0914:EE_
X-MS-PublicTrafficType: Email
client-request-id: ff841a1e-c703-4f92-82c5-5b50c187f632
request-id: 36072f68-e4fd-48ce-b38a-08df5791f220
X-MS-Office365-Filtering-Correlation-Id: 36072f68-e4fd-48ce-b38a-08df5791f220
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|23021999003|12121999013|260925184616899003|5072599009|37011999003|15080799012|25010399006|24021099003|55001999006|39105399006|4140399003|8060799015|19110799012|20031999006|24071999003|3412199025|440099028|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?k48CLaYoKFeiTt36VKFRu3dRjWP7Qn63u5VwX8qGQHdx+rM987ugTeYgulty?=
 =?us-ascii?Q?X/sRCiB9TDr98XxSPVoNXiuontUs9XNYAviMB6V6IW6wwp274hJKk9Ss/m5P?=
 =?us-ascii?Q?5wctLrJC79oCb3j289KJXTut8Kz1Ap2u1ig+scSMFSfcqLsCSTa6yAGVqHR8?=
 =?us-ascii?Q?SdfxX2h4NHxQYfWt577t7A2Cigg02SK2r7ZH8X81iUHiQ0Qycei/hUMQ+u73?=
 =?us-ascii?Q?8A7kdxE2KQvIy0rOF7JHhxhvJY+ff3xcQoimPvGk/6q/VGU27MISmAJpLCQf?=
 =?us-ascii?Q?UfAIuwRoP/+a/EDwbRJVN9qBLaxoM2RB+WIDXJa+SCoD4FPA4dIF9H/VlAT5?=
 =?us-ascii?Q?rhPPOIEUH1hezUrIEmqye5OSBfAjxrLdfignftU/CvaTo9BQ1DawIgko681P?=
 =?us-ascii?Q?BXZGPBImFX4/qRx7+F0u/3Ii/5RFr9CPEptdMWm6ZrXIKgtx9tmHob7n/Nzt?=
 =?us-ascii?Q?LLS5VL4If4G1W3R20h2U5TqANmp7Jc3XDlzDCWzCFmE7oLnlgj1rIieMD85n?=
 =?us-ascii?Q?/o3Wm2dnJbYh4mJy28SbFZFHnnJYF9jgcn491+/6EHCUQ461ip8Lh5iRzg9t?=
 =?us-ascii?Q?KP4BNMx/cG9scCIV/8635wZesxLTi3rfaEEzqolSJ/dq67Q3oyD3pNFbVa6T?=
 =?us-ascii?Q?h2vaWfX7qwkM3BgXAxODw9zOrDjeQfdk+Dc//EPVCOZnOBuQ0wLmX4ts98Fc?=
 =?us-ascii?Q?U5H40wY9WEd2b4ByyTMkqx8BWdg90+xabYu84yFmi5iBC6/3b+HWzAeBMGo2?=
 =?us-ascii?Q?zEn9KLQyhS419j/iFw+4z51S/Tk0cSf19YzUXASL3K1HXnBMaYSAyTV963+M?=
 =?us-ascii?Q?wme4hsjSiu8qUvOM4KU7CZhCaZaEW1tmXFVf6HisPcN9SO7TKooHxuBkcjJ1?=
 =?us-ascii?Q?iImRN3PD9xzD2U3Ip3D9u6vNBphE32kj0xksLZuhPjxAIDKhMpknqZw5E6qA?=
 =?us-ascii?Q?BVEvzfgq1+ofLkvPFFUmu7Lfl5J9/DOzFSEfht8VhbwEiZX1OC4qIOq+gHnC?=
 =?us-ascii?Q?B+3jWiDZ44s1NFkntdoLGC+fHsBrzvRmUJe16Lf/HMMRuorpW2FX9bczl7yZ?=
 =?us-ascii?Q?JFD53qumy7XWlHXxZA0Tkx9LiAa3FA=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Ze5o7CEL814hpmT5Z1X67WUsKqNO6YStFW0vbpx3nZTPQ+uNiIaGbQS1LQf6?=
 =?us-ascii?Q?q0h1EvgulO7XpsIwVrdVOZMsectnnIY9YAnbHiC1wub6rHV9xDV9FvVvq2ji?=
 =?us-ascii?Q?LgKyjKo1nahjhoUhE3nMwY32Yw8AAsnOcETEgRWj5MGUur8VFl9buL+HX9p6?=
 =?us-ascii?Q?U9WJVbXaIM1roNG8U3dsJJz+ZeBu2kV+8iXK9waQzcSMpQWYwQRKExsm5vQc?=
 =?us-ascii?Q?Q/4EATYlYAJjYy4zR9KColHX40rl5KbdEgClgW0tqnKv/TQh1sETHFOYjR+j?=
 =?us-ascii?Q?AaSqLnm/PEaf9+IsPZiFSNWtyt4QwInR0pC1z46Hg1wjv2tZ6nFftSuxGWp1?=
 =?us-ascii?Q?DkzwAljrMgUkBr5joKj8MUoxTSeXQXAQAaLbmsqNEx332Qy1RVQ2bHe7k90V?=
 =?us-ascii?Q?RXnA7S47S0HFUpmDo7IIIzCl61qKJVL8L5iE7zMnmmK8fnaiuQOWqvH7U/VA?=
 =?us-ascii?Q?qXIIP/Bm0qd9D4fYTtccc+sI4gXVOZoS9LjQ/JbEf7UCGMRDAt8z+boyT1OK?=
 =?us-ascii?Q?5TtqDKejAmt1jwPhBIr4+W76C1FEAz+sOP2v2M3QpnQa8S1v+7c1+B+D8W7d?=
 =?us-ascii?Q?RByEpa6jXMe6PkrfBDgzPKzbQ8cfiwxc4DlGKjLC/eTebVwtE7Xna2wYTbEE?=
 =?us-ascii?Q?KHC7x6TBkOAq7KTGo1gX8sxs3xpbJnbr7T9teVI4rvEL20Fey5v8Ny7RxCFl?=
 =?us-ascii?Q?QF2OLGKhe4ORSvNa0thsFdd3wKh3zTYejp6//eYDfBXUaCTCRwJ36grEYgBs?=
 =?us-ascii?Q?M/gkemkFKKmOdV8VummCX2PY8DobLXnhbkOETJwMLNxoBtkkwY5gwclu3wTP?=
 =?us-ascii?Q?HVtBJPm79FsWgxr6twHBjaKOXobi1HxquDc14iqYU3AfzzZkuAG89Q860obA?=
 =?us-ascii?Q?Htd9wQ+WUdZH+M6ZLb6lit3v2PFD14RYTGl7ASnQEDp4+ftE2fLOZ4DDtMqq?=
 =?us-ascii?Q?kHARTJvoiuncqd9R97V4KhC8jQ0YoYBCz0/o+HCHBQb2j1kUKPZDr++C3RkS?=
 =?us-ascii?Q?Iq4LNrJnPwzhzc/Rj+IIOt3o5DHTC6JOVDYugZXzi1wySuJmNgNa54f7/DV3?=
 =?us-ascii?Q?Q7IPy5nm4hd1LYO/yGuLGN3SnT32P4GhgMQXOgRLCgNIYt5rrOxBZTsCH2jP?=
 =?us-ascii?Q?ZaIHi1mPEdSRy4QA8tBkyrjuInDH6cM9vmn9oYJUNfdPjUx+sFP5nxMEyX3q?=
 =?us-ascii?Q?1+xA3ksx5v+5+uTIXuC3D9ctDNsilW7y1UHP+8hLpDkW1gU+bs9cGJUWPlN7?=
 =?us-ascii?Q?gxPu2/rc7TFpCKk+tYDB3jYf5HwtCuJlV4mMR6bbQNtKWuBHZSP7CLhhVx3U?=
 =?us-ascii?Q?9P1bQ/081aRKlzFvR28KBSWDauLMONmu1f5Bz9NBBYQQvwgVjg/88YbK/UEl?=
 =?us-ascii?Q?2xLc2VJiVzK1aNFZY3ccMfat9ZZ8Zq2qfnbt6r71X6GuGAlXIQ=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 36072f68-e4fd-48ce-b38a-08df5791f220
X-MS-Exchange-CrossTenant-AuthSource: FRWP193MB2760.EURP193.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 14:20:45.6318
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8P193MB0914

RFCOMM can accept a DLC MTU that exceeds what the underlying L2CAP
session can carry. The receive path also needs to enforce the declared
lengths of MCC commands and outer frames.

Patch 1 caps the DLC MTU from a PN response at the session MTU. Patch 2
limits MCC parsing to the declared payload. Patch 3 checks the outer
frame length and allows the extra UIH/PF credit octet only when
credit-based flow control is active.

I plan to post separate RFCOMM series for credit handling, lifetime and
send races, and modem and TTY state once this series lands.

The BlueZ RFCOMM suite passed all 39 tests with all three patches applied.
Targeted peer tests covered oversized PN responses, malformed MCC
commands, short and long outer frames, and credit octet handling with
credit-based flow control enabled and disabled. The credit-mode test
checked that the extra octet stays out of the application payload. The
transmit credit counter was outside that test's scope.

I used OpenAI coding assistants to inspect the RFCOMM code, draft the
fixes and tests, run and interpret QEMU regressions, and prepare the
changelogs. I reviewed each patch and confirmed its sign-off.

William Burton (3):
  Bluetooth: RFCOMM: bound PN response MTU by the session
  Bluetooth: RFCOMM: bound MCC payload by its declared length
  Bluetooth: RFCOMM: validate frame length and credit mode

 net/bluetooth/rfcomm/core.c | 65 +++++++++++++++++++++++++++++++++----
 1 file changed, 58 insertions(+), 7 deletions(-)


base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
-- 
2.53.0

