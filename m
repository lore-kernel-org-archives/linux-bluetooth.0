Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.51.87
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797074596;
	b=xryZcMzZroILmMVQI1nNHhFZMrL5V561S1hEGk4XSPAskBaCcGi8YZiiL2rqQnTD/W/v
	 J6EEa9Dx02Tx2WmD2e3VEMEQopFOEF3xXa6O9COeelzPy5qs1AEnCvxKiYygRmV6RkccH
	 gmYLpaZ7TxlkVziUyG1JEPN6UV9vRfq75fj/+t71cWrElbsTpmiX8/ZT2yKi8Oy5prJhy
	 p6iEmnEDrX0J0lW/Ru+x48VIuY+D0DO2vMsPEOMGVJ7if463gRuEBmRx4vKIYubSC6Brh
	 0+ALnm+qkdtJQsb+3RNIhZUZDMOe1lnc48f4eTXceUpWPcn+rPvJryECouGu2k7FiLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074596;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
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
	bh=Yw5mnTsWO4eq5TxdEdPV7L+W3yCpXnk5MDn/IyBurU0=;
	b=06tBeLy3bz/ifkF6uGn8JpQvnPhpKjgKcgTLstSFDc5aFeWowrZOFBJ6ZxTawK5q40mb
	 tSKsoH/+pE18pPUN59ZNORifTw0EIj8sWWOb+nXWDoguHt9MtLvvHfFqijRt65ZEvF0d6
	 MF1fd+HIcryGv6YAiqWirtvjrVaab4RVwVS1kuJfVLLRebxDBk2av63aXf1cSz3aDyYqx
	 xdpeA+Vo9d2Jhzfg5uaMTalo/ZJN0+RrULXEpKoXRUXgbPyvGOEgFC+id3LUfOJb4r6V/
	 9zyIkZvMB7waR5JF0zJ5+3MypRQgYN5vuXjpYcXEiaHdCC+soGJ5ayZl2QVYkCbzGrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=DFF6Ekhp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.51.87
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazolkn19013087.outbound.protection.outlook.com [52.103.51.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0CDA606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 11:23:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0CDA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=DFF6Ekhp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hDH8AI0NGfr6DVy0J3g2OC8gap8A9kywbznsti9uIVviAcERRj4IaKtZvAqZb6x+JIoYL1SfwFFBZq5HvfC/tQL3dD2qu9aMq8eg+WIntRao9Zx8lb/dJl8p/pmFT6COUCD2lEpft2Df7m0ttFk5WqPOxEETty2NZX5QX47P+HAQd8QZkVwL4MlZ6okzE3vBkFbKTHdyuzD7PkRjGsK/oxIMBYdokYYhEmobOmnrHskIKZusHP+lp9dgwccWSSr6Hh+x1juIwM+2UxLDWqhj8FvlMVHotXoB7yPstCipRmFrCD7v43qu5WWloxOi0hC7W9gvEqE+s9homamqyPa7aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Yw5mnTsWO4eq5TxdEdPV7L+W3yCpXnk5MDn/IyBurU0=;
 b=rcO24MnV2MHd4SEiTZI1+e8RsjMuiyUIUQjlNmICrolDpeol/L1wwA+ItURJQAX56/ynO8IhlJGeXjXkwNqTVbq2MwhenKFpxqhmofMRqYHKs2u0WIMUjXwmIZUPa//8ot33h8FgxJGtEQOPh/T3zwoTGXeB8+QqW04brABJ3q3vJR076IsbI8yWP3CZiAOUA1Wl4Pr8khSwHL2UNqK6rwVTsyas+0Ai9O81d/QbzmjexV70dvn6CPgYKcKjppvlQD6S7bBe0MlIx1CaOdnEPPu31oNi20Fl9glAYDq0w0PsblZPQxJNhWaCy7fiiXBY4gSQ8XLeN+g3RAmRAQvYqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Yw5mnTsWO4eq5TxdEdPV7L+W3yCpXnk5MDn/IyBurU0=;
 b=DFF6EkhpJhykTemn5UTItstCjeuf6MjE8zLpqo/ONsHEeZKHbyo2JlTslekE3ikc96hQvPCFuJzpryYI9JkhcU1BaML/GdFUZATjvQJluSBheMt1ER9di7jHncdN01OdyAhkUcSIiy4ojme0geInPb/67TvE4QOfrhaublbRbqLN6wM58wZEiqsn/5RtiTTcZb+Dl8Q46oBcgCzaNiatLEWA705Ki9uXl10aRrdASLsGra1R0BHuh/mLlYkH6rlyAV+q+G3Tb+06xauaAtmLxkFj1Kc8WAswvczIpuHFHWBaNTEF2q6/YGydLC55ZTBvZ5fr77Mlmc5oCyPBuKXtYw==
Received: from FRWP193MB2760.EURP193.PROD.OUTLOOK.COM (2603:10a6:d10:182::12)
 by AM8P193MB0818.EURP193.PROD.OUTLOOK.COM with HTTP via P2P; Sat, 12 Dec 2026
 11:23:13 +0000
Received: from FRWP193MB2760.EURP193.PROD.OUTLOOK.COM
 ([fe80::5b3:7dc9:dfe0:e7e2]) by FRWP193MB2760.EURP193.PROD.OUTLOOK.COM
 ([fe80::5b3:7dc9:dfe0:e7e2%4]) with mapi id 15.21.0688.013; Sat, 12 Dec 2026
 11:23:13 +0000
From: William Burton <will.burton.linux@outlook.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ] emulator: Fix RFCOMM data length encoding
Date: Sat, 12 Dec 2026 11:23:04 +0000
Message-ID:
 <FRWP193MB27602CF34F84E1E3AAFADCFCA2522@FRWP193MB2760.EURP193.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1.windows.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PR3P191CA0014.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:102:54::19) To FRWP193MB2760.EURP193.PROD.OUTLOOK.COM
 (2603:10a6:d10:182::12)
X-Microsoft-Original-Message-ID:
 <20261212112304.1164-1-will.burton.linux@outlook.com>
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
X-MS-TrafficTypeDiagnostic: FRWP193MB2760:EE_|AM8P193MB0818:EE_
X-MS-PublicTrafficType: Email
client-request-id: 25d9f417-522b-417e-9203-b41a6791695e
request-id: 15b75430-e374-482c-81b2-08df58424f1d
X-MS-Office365-Filtering-Correlation-Id: 15b75430-e374-482c-81b2-08df58424f1d
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|51005399006|55001999006|24021099003|25010399006|19110799012|8060799015|260925184616899003|41001999006|5072599009|15080799012|23021999003|37011999003|40105399003|440099028|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?h1j9UxQomqZlkF6GrOE7w1IrSUCTkmuRzufoVZgmeZsF9VdPCPTDWiTsdOHb?=
 =?us-ascii?Q?RO9wauNZm1k/9tR4NABqeqdSimhXXZV/k+ZZhpeK5/meN1b8kiWcOrM3/jnC?=
 =?us-ascii?Q?8ZELi8euOi3iefGAU4c/BT8+mHYlUjko9VSPQb521XstWfP3nSV3SFe2rUaO?=
 =?us-ascii?Q?zd909OSE/A4RdvlE36H3RMJkrWqVC/4sMwQpg41g4cAKYMmyM1mNJhLhmE17?=
 =?us-ascii?Q?mYgzf1eRKiON+hTxYERpLIHRKL5fpO9A6JJFiSIvYF227iak+u4oqY6p4/wV?=
 =?us-ascii?Q?C9NsKZuyMIFZ3J1PtGtEHSjVIxyuN16uRs3kkbxtjZQgwJSP3BY1V893FQAA?=
 =?us-ascii?Q?M628J2xQKAHy4nRnxOrZrfxHJdnMT5bwdTKiJMq5HBNFTMm+ZqiTwz4b432D?=
 =?us-ascii?Q?G3RY8QMhblp4mI0fFiT9VP//QtBi/uZCSxy4wmwTNiAaZRM0SIXtd9RNiCpS?=
 =?us-ascii?Q?ZYcf9x81x2PWp0Gx9d3Dt20LDPBYxNVLPsEft+YpDVEsag64IiaG/xEjK9Tz?=
 =?us-ascii?Q?QkM7J9IkzSyIEmxn+69397UGdiNSflrUD1ztLwpI8PFHtke6MqLrCEXbup08?=
 =?us-ascii?Q?+qTmMzI9lN7Pi7VHYI0al7IceMvp3NyZd6rOaJ4Hlv8AhnD+ECLEaEdRBx9H?=
 =?us-ascii?Q?/9b8MQLpllQwKFgGp9sr/bdtjGXSB0vJUQp9FNtxB1ET+egnXgeMy7/DPayB?=
 =?us-ascii?Q?0s5pJJnoxsPCfkvDztDaQ+wTOnvwjqcy6KtRV4TFUT2c+RuMAaqcLvXTiDuB?=
 =?us-ascii?Q?3nprLtuLqw4k/2NXlkVLs0jqrPb1k3vl8AkRDL8coBvQJReLgOBbuRHHXgNW?=
 =?us-ascii?Q?lS6It8Q/tmN4Dve5dRyBFJcLtU5R5MNPqVkcDNC1nRwYPJHhkCX5URcFLO7B?=
 =?us-ascii?Q?MEAPa9JNaYvXJdYOwCHhlOiDV0IKq2tza7dIdRHnztf8CqozuCTJGxV0hbut?=
 =?us-ascii?Q?EfbJ8kyw12Qkf3xAc+jIYx9slgfxQa69RYo6avt6ZxunMF9sExxEdEMdfKZ1?=
 =?us-ascii?Q?YNNws81hYknohh+qp/vb8tLTdUulb3eAR2R6bpCTQpt+xnQ=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?KIJg7DcRxX+2OEdK5C9LaR91A4dGSbaoSvdfG5ibqfN9pf+drvhMFVWQh4/8?=
 =?us-ascii?Q?vA1Zh4tCA0yxfMen0mta6P7dAGh6f+l2IXhsR5yq4D/nAQSNw117gkM9USY8?=
 =?us-ascii?Q?4jrE3RMsOrXBA4AiVQmAocwOXhmRkJt3cwAOYGG5ofTa/59OK9Lmg5sehgeN?=
 =?us-ascii?Q?aaXyrZL+y+KUKyLpQe2ONU6Ekj+2ja1+E45wSLtW6REXWWUVlGjERv4s8UNE?=
 =?us-ascii?Q?WH9q6z03TpHh8OYNVxTgycIO+53qdxQvDnv7tTE1qgz6bvXJbtHkVC0ZEfDo?=
 =?us-ascii?Q?0mpqRQFq0IrKZ5OI0toe5Hupe8MzHunXAs6yhrPlzfklCdJhczuOT3MNKGUJ?=
 =?us-ascii?Q?HFPCXyi9L1GPXgST6MDyh8O6pImVwHaTXOe3l1euhXNllBKsthrHgkRX4jM6?=
 =?us-ascii?Q?aAWxAKoZq1Y5znfFVJP4MixulLOWlcLOKDWtAuildQ1TldbqI1choWoT/OIx?=
 =?us-ascii?Q?sxsJdAQJcXOl6GkWAUZrBdauIc931N/4Idqwov15X1PI2Qla4Tp8U1w8O1cz?=
 =?us-ascii?Q?P7a5XW4f6d95L+zvIj71TE7e17BjMQKYuc5023oxRmuAUa63W61op4lPViXh?=
 =?us-ascii?Q?yN7ZY23Xn/kzoqxcMPeuj0JTuGkQDpkdueMJV777n4/jLhvSJIl62Ogujjkt?=
 =?us-ascii?Q?JkzNHKkzZNuHlnVuDJ/kHjKngfXa71rc1y0yXiiVjpjxbPEZy1XATTLbDGAT?=
 =?us-ascii?Q?mWLENtdblLa1c99496nCtZWEeD5aLR9L4keNSZIsbWOf8UmgGw1OhRkCFThl?=
 =?us-ascii?Q?fcXfQ5leJhY3jX5lZaofLPKQ0Grsobmb5SjgA63mSWMd9QW8wpstrtnPM7j7?=
 =?us-ascii?Q?ABklSGskSBRuftUvWhY017TveAoaH4ngEHuIvTotNCGfj12vGUg3Vcruiiuo?=
 =?us-ascii?Q?1lqf52fTAaDNIw80XKwhL561MMhACyI5b9I2PNuKgjxd8Wn8O65HoDIcBrst?=
 =?us-ascii?Q?cYzuzO6YmHVwZpiAeN3NdGerzY7PvPXlJaj5+KbfWexWUP7mn3BJhksOv2Vu?=
 =?us-ascii?Q?BoXqIiaNKSD2XDuKGzUetUbzFt2dcGX5qjuF/hk7jJ05ZIc4xqtX9j2mVBhv?=
 =?us-ascii?Q?mBwqRgBnkWjBen4zFJrr8kn74pvorNlzaomRMnLiexxWX8he/ZYjvSA1rEcz?=
 =?us-ascii?Q?T475qkmb5ZJZjXv5s1itkpzwF7BjOYdl5hABSNxUAsA6ac3IblMc9AR7U3OU?=
 =?us-ascii?Q?R7eUQSUAeIWdk9l3HjFP8TTuWECQ0ZapK4HkNZtiTHR27BQ8wLVRf0UDpJEd?=
 =?us-ascii?Q?NI8e10zREkO+RQQUtKDij9l5zMbrudKuzBPelsYBH/GprvlwX3suoQ5lLPY+?=
 =?us-ascii?Q?hPpQ3VZ2raou6YOnaV+aL2nKn7CyUDgSv0GORqyAmZsees9+LK/78b2wMdv+?=
 =?us-ascii?Q?7oo5tQK1yXbGRLBIyTf0mVi/780dyTUnLcMEnhGLb4tJ/6Il/w=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 15b75430-e374-482c-81b2-08df58424f1d
X-MS-Exchange-CrossTenant-AuthSource: FRWP193MB2760.EURP193.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 11:23:13.0771
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8P193MB0818

bthost_send_rfcomm_data() includes the frame header in the advertised
information length but copies only the requested payload bytes. The
two-octet form also leaves its high length octet unset. Kernels that
validate RFCOMM frame lengths therefore drop the emulator's data frames,
and both rfcomm-tester read-success cases time out.

Encode the payload length alone and write both octets of the long form.
Reject payloads above the length field's 15-bit limit with a debug
message. Against the same kernel, the stock tester passes 11/13 cases
while the corrected tester passes 13/13.

Fixes: e157b7f28edd ("emulator/bthost: Add function to send RFCOMM UIH frames from bthost")
Assisted-by: Codex:GPT-6
---
 emulator/bthost.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/emulator/bthost.c b/emulator/bthost.c
index e0c70a3ba..64dcd847c 100644
--- a/emulator/bthost.c
+++ b/emulator/bthost.c
@@ -4536,6 +4536,12 @@ void bthost_send_rfcomm_data(struct bthost *bthost, uint16_t handle,
 	if (!rcconn)
 		return;
 
+	if (len > 0x7fff) {
+		bthost_debug(bthost,
+			"RFCOMM error: length %u > 32767, not sent", len);
+		return;
+	}
+
 	if (len > 127)
 		uih_len = len + sizeof(struct rfcomm_cmd) + sizeof(uint8_t);
 	else
@@ -4549,10 +4555,13 @@ void bthost_send_rfcomm_data(struct bthost *bthost, uint16_t handle,
 	hdr->address = RFCOMM_ADDR(1, channel * 2);
 	hdr->control = RFCOMM_CTRL(RFCOMM_UIH, 0);
 	if (len > 127) {
-		hdr->length  = RFCOMM_LEN16(cpu_to_le16(sizeof(*hdr) + len));
+		uint16_t encoded_len = RFCOMM_LEN16(len);
+
+		hdr->length = encoded_len & 0xff;
+		uih_frame[sizeof(*hdr)] = encoded_len >> 8;
 		memcpy(uih_frame + sizeof(*hdr) + 1, data, len);
 	} else {
-		hdr->length  = RFCOMM_LEN8(sizeof(*hdr) + len);
+		hdr->length = RFCOMM_LEN8(len);
 		memcpy(uih_frame + sizeof(*hdr), data, len);
 	}
 
-- 
2.53.0

