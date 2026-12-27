Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.152.113
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798352587;
	b=gMv/xBP570d6EMoq3DeEVyE/47gAwcjkeb7rlub2QHuYgQw8ftNgUDZc1qPB4qYANrip
	 LUxBT69yntcLZN0pHlMnMpvmlP8b0diZumf0Vj5/wrijISdaYYC5LVD32mai6ObzKKU20
	 RVPAbDXcMstscnBoHNpO0MfnPvQ63ST/sp8xexmSRGnbmlKSjCng6fnmDbH0hEiesdHM/
	 VpURrU4bFKc9YgwggoXk4k+Y/JbeYS4+vRhO803an7Y+2jA5g+Ya2Vy/Po2hBXwi7ltMj
	 mT8+gev1QGnObsQ8cPqR0nSMQI31ZP4mhmjlXLbxaSvtsUZhxUb91S1OOdNdPxysHtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798352587;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ciYLdEfDesu/pUe2hAh/1ydC1i20cPgwqs51v9B8ELg=;
	b=qehPMxF4lpKv7Sy/1QhUZ3YYud0knKMjzQbO2hCxpEFhcAUpovvlrj0ZPM/Ye/QV0saE
	 RAWQdW6mzaPxZaXshr1HOY3wpZz5QqWFDnG8Ma04UQ1vljZfhzgfY4ZOY1pJmsmP44IHo
	 Thde/espOFtmKM+DEHXXryQviUkxAdmVqKJCS5Se3YFW2jpFoSqfribelNU5NM6D0R2MD
	 TZOyaQio/bKdb4tPNN6ePBvCV84EpAGD+7xDTDsrzY6mRNr+O8+xYC5l1rejvZZrh0k89
	 VdHbBYbm7mT33zP+47lq2tsnFqoLzhnZ7ScfW+08Gm1NemXbAxw/0c5sJcI9lDeP/1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=heitbaum.com;
	spf=pass smtp.mailfrom=heitbaum.com;
	dkim=pass header.d=heitbaum.com header.i=@heitbaum.com header.a=rsa-sha256 header.s=selector1 header.b=ltQ2zVIM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.152.113
Received: from MEUPR01CU001.outbound.protection.outlook.com (mail-australiasoutheastazon11020113.outbound.protection.outlook.com [52.101.152.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB889606A31A;
	Sun, 27 Dec 2026 06:23:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB889606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=heitbaum.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=heitbaum.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=heitbaum.com header.i=@heitbaum.com header.a=rsa-sha256 header.s=selector1 header.b=ltQ2zVIM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aN6k9lP2XCM2rkAIIlCO9WlOpjp6VaBZTRjgeeUeMDvRUNcnk4E94TSa3uD0HD0Zfr38JjNNT0dS7jGet9s0KM9Rey/WLlYHgn+JXYHZAPazz5hQ4uZcALLMJnifAxhLE/ePvoNxMHMW6P3OzfFWb3Hykb4mTrnh42pmyzyEA7inmi3gSA/k29aBaFpAzkXsycXRMo/gMMU2C6D7gY0KqTLECoZgM3GX89qlwkkEqyhRfftuAbbF3zbFeMGIlWVxl4XLC5ipSpDHo2uqOYadT1TFYfJNEwOs9tpMqRYMi5AhNzfgYVK3mm28Rhi5ajp+l0vFfJB3Lsr2M9El43HxaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ciYLdEfDesu/pUe2hAh/1ydC1i20cPgwqs51v9B8ELg=;
 b=jRRxZyjigoIghcXwTrZPazpRq48R//FfrdzzG876/wlZHexEfgPh0aqucpoGisLL8RIRBMzpERWhHPeB5tPWqGmsOAAxl6PoRB5quQFG4OLg1ZDZ5gjRRWdLkObjEEzkejj4Gnz7niLj/146+yVOOv1hCFxayxmfkvVLaidBgmN/QSPNybaJLZaD2CmbFSC9tw/p1nVP24og/aY/9VhUdffFlcETWpA1ahmjAGTXy8+inCeJv6DlxfY5ZveKpogQtDbX7FKw8HgzzU9OTtEazx1cGNIVL35XvorVTR6SIzX9G90+WeUtg71OdsekS6znJV6xEDyELfuPre37MbOv1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=heitbaum.com; dmarc=pass action=none header.from=heitbaum.com;
 dkim=pass header.d=heitbaum.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=heitbaum.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ciYLdEfDesu/pUe2hAh/1ydC1i20cPgwqs51v9B8ELg=;
 b=ltQ2zVIMQtI+njdkCnTFjDCDpopdA6GVPPCH7qAc0L+jhlgHOz77Lx4ae3cWGg1KtgxNf37rDKxs+d04OE7gcR1wF550HR+0fN33zygWKdUyrrQdjkFDRALUbY0yIXen9EK17jQC1n1sjTJWTdAxaGUSFtCBhk5XBKd35nS1EcDB38izr8hyCn0EAc3lmUq8yKwhN+UHUcZHyzF5n7qRDvrWkNKUr93CVlupMNhCMNcPxaIM6ceXGF45uXvNDli+jQakYak5Y/4o5GrGDn1PyFT4r8CxaQL+ORFMmITBIY/v+B/IMeagqgQ4vkFrHPYZIuJ5XsHZKVAeRmMK0cDfzw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=heitbaum.com;
Received: from SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM (2603:10c6:10:369::12)
 by ME6P282MB6681.AUSP282.PROD.OUTLOOK.COM (2603:10c6:220:280::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sun, 27 Dec
 2026 06:23:02 +0000
Received: from SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM
 ([fe80::5187:184f:1cc4:9777]) by SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM
 ([fe80::5187:184f:1cc4:9777%3]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 06:23:01 +0000
From: Rudi Heitbaum <rudi@heitbaum.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Rudi Heitbaum <rudi@heitbaum.com>
Subject: [PATCH RESEND] Bluetooth: btsdio: Do not bind to non-removable BCM4359
Date: Sun, 27 Dec 2026 17:22:37 +1100
Message-ID: <20261227062237.1160-1-rudi@heitbaum.com>
X-Mailer: git-send-email 2.55.0.windows.5
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MEWPR01CA0232.ausprd01.prod.outlook.com
 (2603:10c6:220:1ea::19) To SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:369::12)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY1P282MB6587:EE_|ME6P282MB6681:EE_
X-MS-Office365-Filtering-Correlation-Id: ecd1cf25-8dcd-4ae5-570a-08df63e1dbbd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|366016|261223233116899003|1800799024|56012099006|18002099003|261102123227099003|261009223027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	8Gn6KfifJntKWM48x9sqQthhews5cEfXAvjoiu/NDOpbnzKTkeHOWsWsb1ssOPo9sdeBfscHQxMjBj3W2G03TDMJLYd/HgkUQFwa9b7GEkDVvkLglCcv6deq1gI9k4HnUB/vCDXTlwD8UWzRAfYd0IILYOC+Gfaf6skHtfTFhWw/XOnlVqa92ES+8rwz/9/gfFeDj/S9irvmDHa8KEzjBLCzVx2KgX9gKHzZueC0hnla/0Wwg48mxx2q+IdJ7hQlCiQWHFgzT29C3fy7+0X3l/qEVImV1cLJXLy4y1S6GsXOlpol3oWhc0J7vAkmPeaJxlxOw7iv3PyMpyLlkBb4/l5fhsw8wcxTk3KgaLGTNEsE0IYe3s9TMKJY8gfHIadVuVI9wkObJaSTirQS3VwoPFbd8doDfrLvpW2vu9xzZzk/MVYBhlntPfrYLAMS0j5p4UZBZCDf2XcMq2wfjhGU0R6Okm+VG78EhtF3ruehHPYlpB+XEOm6QBQCnABoCmPcwhmOPH8PslfYKzkOqVPQglIMENzKiUOD1UL+IqYii8BjmKE+uZVEWYXIbPVBVqlAGRPxPWuY8uK865zpVDzVfUZ1BNSsB4KnoB1AL//TX1QJcJf62c7/6ewa5w6Qk4uODcACNfUj5X5AzaO+N9kxQfLGoR3xYRzV4/MnfZO1vkc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(261223233116899003)(1800799024)(56012099006)(18002099003)(261102123227099003)(261009223027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?46cGjdvPsGCcXVItM6IMYylWluTtHiZbJ4ZxjQmoSm1eKg30BAPhNHkz1NDu?=
 =?us-ascii?Q?EL/D8pLSYB6BcrUlfU5C3RUwBb9PlDABtgGleU6CTlc2fEebOAEd7D3JKIOe?=
 =?us-ascii?Q?MTtGbcuq6okEjDiIXhXwE5iDWC7hCkoBNZeMkLoZ+/g1ND/81Bb/0T/nMEuM?=
 =?us-ascii?Q?VCbKfWsqwuHvbGaRKDfTvO/IGUA0pQa3ohvqGYqE6OTvxi+4mT9UZBQO+xaJ?=
 =?us-ascii?Q?UPOFP2dwCRV6LpBwAxhBQt1U8hEu3Ul8rPaNWo8E2ZpGtWw3QfqLObwHF4fp?=
 =?us-ascii?Q?GLMKvgGUQ46RDDtudjouTIYdIiZ5K1onBISxRrJP/FNoM69kB+EhmgEtkFSI?=
 =?us-ascii?Q?IPHNh3u1in1YOlPRQI8B/rTKMyRgJK5GLk7TOJAjNEP5RJgQuX2LJe/ourjc?=
 =?us-ascii?Q?Skbb6lKUWKAwKH+KTgDwmYY2vZujmfFWWKoe/9Vl5tniLm1GKp7bh71/Iclx?=
 =?us-ascii?Q?CYTbgdYHBSsjUtIniGoJQdifFq+X9PUslZp+1bc95torGBtjcm4Q4Ctxzpb8?=
 =?us-ascii?Q?53D5/8k5wE+0gfbbHtp9/XSEgX1PVExxfZs3tpTKpLdts8xieohzHHwBnjby?=
 =?us-ascii?Q?GjJooG55keHbBbAuGrZl5rQuaJJFv1YP1553c6maqkhw1ktcwoKhZA0i5eHz?=
 =?us-ascii?Q?2HyldjOxI/xG1/SjAD6U0QZmlTzTPoGZC+Lm5sECbP2H7WFyYAqQ8MuO7wB1?=
 =?us-ascii?Q?OOzgdEXurgT2aWeH/LIueBR53xBHctQGJDNGmOGuREaoEMe+0qTMfNPb15c3?=
 =?us-ascii?Q?QkyAO3Oo2uMkwOZsoqjUkVZ4RKlfGBmSPB1lBt6UNjag+wbrYXKJJpabXq8n?=
 =?us-ascii?Q?FxWoVdIj7T3U8OewEB15QlW8uInaDDeO6ORrTB9py+OjLdbIKCnkWyxqtTw4?=
 =?us-ascii?Q?uLk+p4i77/bBjkDiXD6CLtdwJTiTg11u62mK4SBWoJ2FKB01rW6ZDM2UPDXx?=
 =?us-ascii?Q?K7uIHnlO3bdGp1aIwEnN6OlyJHExxWyy+XpV6sTi0w2YLcpW6b88HYy7amxo?=
 =?us-ascii?Q?V+CNI97Cb8yVfB14YJOEbsNU6995nmWrPdpdAFquhTDCJdhITyIsSaG8ynxR?=
 =?us-ascii?Q?DJ+QUxtMi3wWAG90mFqNk1R0W2KulAgNDLx4I1lHbmD5GfoBlRQIQumqsdHF?=
 =?us-ascii?Q?dt0ZYGv3BAG2gn0ihhMvpp5JWKKCRgnlqJLhOC/T4iX0VEFl8dPBaPT3O2h1?=
 =?us-ascii?Q?VG6VZXBaYErtfENOOyvFCLdgb7vAqD69u/OAcUQr4cVFzVndUOTaBoZrC5Qd?=
 =?us-ascii?Q?yQwZ0VWcqZkhlaNUbmymuWM0zgfT7M6xFY33rIKXRhRa4dTyCyDSXoGb+4Qx?=
 =?us-ascii?Q?WGvrb1vshgp9DNSDsPydDosv5d9jUH9p6O/xq9A+rKHabAsLnoliKpG9KMJQ?=
 =?us-ascii?Q?/vN3vY5jKvObDjDeKkOaOO/ACRHATM9FcY7S/s2znR0MV2xlMWNKmz8Tdadj?=
 =?us-ascii?Q?jRIy3qeQy5VRZgkH0gLgT1SbvhaoGxlemgcu8SkIBEhxFdBfWpC+t+h1jkrk?=
 =?us-ascii?Q?zs1bNKHmgjqUVmBchv2kdAJBmfVXZDOeM+ERFJSRNb9awaSNgb9pUW8ZzuR7?=
 =?us-ascii?Q?rfQOyKTT/X1dtPtc7ZBA6ocCJRxRoCWPs7UGKxATyIY5Pmsn45W5124YBh8K?=
 =?us-ascii?Q?Q7w2XFTnSFv8LwBcf6/xFPHQI1Fc9AqH46OhZH8xwJ8+KvmtOViyGya2QUCe?=
 =?us-ascii?Q?e2KzoiRHp1HyPUrv9qttmWtpcWCSA6IpZVSIX0SKXtGfZzwh?=
X-OriginatorOrg: heitbaum.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ecd1cf25-8dcd-4ae5-570a-08df63e1dbbd
X-MS-Exchange-CrossTenant-AuthSource: SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 06:23:01.6850
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 35ffebb5-7282-4da6-8519-efab29b0108e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /R3jtMYKZUpSb7pE7WgDnN8Q+6njG0GVy4ZIu9v8Gg9NH3TePxLrF2hBHbT+03zhqMFLa9HuBIXhDkdk8bFscA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ME6P282MB6681

BCM4359 devices on a non-removable SDIO host use a UART connection
for Bluetooth and the advertised btsdio support as an SDIO function
should be ignored.

Signed-off-by: Rudi Heitbaum <rudi@heitbaum.com>
---
Resend: no response to the original posting on 2026-08-24, which
patchwork has since archived. Unchanged, and still applies to
bluetooth-next.

 drivers/bluetooth/btsdio.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/bluetooth/btsdio.c b/drivers/bluetooth/btsdio.c
index 8325655ce6aa..0927f29660bb 100644
--- a/drivers/bluetooth/btsdio.c
+++ b/drivers/bluetooth/btsdio.c
@@ -295,6 +295,7 @@ static int btsdio_probe(struct sdio_func *func,
 		case SDIO_DEVICE_ID_BROADCOM_4345:
 		case SDIO_DEVICE_ID_BROADCOM_43455:
 		case SDIO_DEVICE_ID_BROADCOM_4356:
+		case SDIO_DEVICE_ID_BROADCOM_4359:
 		case SDIO_DEVICE_ID_BROADCOM_CYPRESS_4373:
 			return -ENODEV;
 		}
-- 
2.53.0

