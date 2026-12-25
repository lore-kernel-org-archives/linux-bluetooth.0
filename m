Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.89
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798235363;
	b=3d7vhJmcj1nW0NVPKAMpQn52XdJb2JS0FbAOVWsJgHkhazVHps/rgWiLsW3t3IMhRge8
	 +KJ5mVcOW0mVn8sPXf1ISGp5mVsoaSZsoSTEOryIm2d9VOUukgrppTVQwd1SjVbZrpDNf
	 euzUAWKAPDQjRaImp5iaZrd3g1+iRpB3SgAsKKeFOtM57CjuU98hfT7zD4/XHl5xWlMMP
	 pzB405ZL5TMckgPfqBE7c/uUOPatyhNzAyoAX4Ij0GpLJ6FjRU+yfTkpsaTPuWE27u8u+
	 2FW0tEGHN4kQy56qbEkyKgwUeMs7IbUduObIpgCF9WP3bN4Zd65WQ3sCazoOC6X+vag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235363;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=zvw49lKa0hluVMmZjgOPDc33RnoO/d9v3RF2C+QJnEA=;
	b=1LzjlboC+aBVN0el5Jss79XCKCmjAlj7RVOf+7F6rIlmfbQzYnF+gciQE1V00fboP1g4
	 TA+IdonjMnZu5Io7oZGtA3Yab6OVYBVOWyiTjuSEezUA/xu8k452r2Ohfu4F+woO5QKn5
	 8x+SF15JABaD+X6wBTipbiSPcoEBPshNVPzXWOWQmu0DJr2Z33xq/zJMq3Z/+iknCzPlX
	 /4GDxDFCniuq4O/i4eEnEWS7LZfp9ttNvM8wRo9GToOODU3yv1ML65MQOROHGPWJavHag
	 mHa3EeXwhcHFych3LAg+6dCJvKoUfORqXFYhdqXDqigyna0cWmvSGqSY4j4gkz5nHcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arescorporation.com;
	spf=pass smtp.mailfrom=arescorporation.com;
	dkim=pass header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=lFEAnLtL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.89
Received: from USG02-BN3-obe.outbound.protection.office365.us (mail-bn3usg02on0089.outbound.protection.office365.us [23.103.208.89])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4DBE606A31A;
	Fri, 25 Dec 2026 21:49:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4DBE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=lFEAnLtL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=EEBM9kGWDmMucwUisof/8EIUQwsaBCgpB70XLIssEjiYMXRQO6okOZNJfU5XpChDBxIFeDnyi9LnMoqvX9TnnWGPochVPvYxfU5VZT66vGvuX+/ZSpo2YmTUIgNiNV5DU3EO0TTiZl4z7ZedBTTuvyJygNYzGYDg/QTrHA7mqCoTHDWa7ifoIl/P2pYO60VcAh6GZXiUwdlbtmnKncO+px9qotw3H1ixR+cXf3V4lRvqO1ukvlG9hWKlex/hqeRNgqoljT6jDjh5r5bS3BLO0gaI/bMQPP3k8qnK6APsEqGijNDITD+E9WB/uIug8kuCdFrssH6jHhPXkV3pEqD2NQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zvw49lKa0hluVMmZjgOPDc33RnoO/d9v3RF2C+QJnEA=;
 b=Lrw0vL4VsdnYBoI6hAX0AVv2/actEoQ3UA51Hjm1RZMPAO+y/giEFHu0NIxx+AMJhPJfWT+t1fqih8alGq/i4tY41tJYyIDvh8MN6gRUh57fLac0KtW19G0Aoks0H0mPAU6tLn2/MWtg7nIGuxYZRqeO40pkJVb+Kg16zFXWZGFflNzRRTyAeQeni4RccWeCGbm6RlNwzmUfzaktiaz+N5FRMGMwH/S0XFe0eGCv74Mn94ZaRIGxWArxi3tGTOgCp8CsVn9WIHR7y84RaqjYsRYTnvqjY8JS9PpQybDqtP3yvUizDmnKhkYgxyqquEndQ6bms6gLTM8TSlpk5m+15w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arescorporation.com; dmarc=pass action=none
 header.from=arescorporation.com; dkim=pass header.d=arescorporation.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arescorporation.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zvw49lKa0hluVMmZjgOPDc33RnoO/d9v3RF2C+QJnEA=;
 b=lFEAnLtL0Wz5M2lMgWMFz60MTXgz9P8UOfWLfET6ND6zCesvK5W8QJVPOT059ggCenEBWgK21AlbEPDLusr7EDTPcMr+Mzdzhp0LoGmclMjsGZ87LPZI6x2LzF8D7MdjIuzhK511iCBfFXaykSsccP6DDy3VsPyF/zze+Vvci6WMPI4lMZhCUrYPyxmQUc7sim2E5IehR/qpxVhjlaxE1Xq8HrPFT15LqO/Yvuk0Zp9jInxLAXdQ6FikjK1+o0KZtvzObcFBupt09aMMHi6EY0WZJP4uO7rbC4GuNkEmb8CEsGZuBh2o3k9aJ5kegin4E4wErAhTlxZRS6FVid+/vg==
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:18f::12)
 by SA1P110MB1518.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:196::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.22; Fri, 25 Dec
 2026 21:49:13 +0000
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f]) by PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f%4]) with mapi id 15.21.0709.020; Fri, 25 Dec 2026
 21:49:13 +0000
From: Daniel Owens <dowens@arescorporation.com>
To: "marcel@holtmann.org" <marcel@holtmann.org>, "luiz.dentz@gmail.com"
	<luiz.dentz@gmail.com>
CC: "linux-bluetooth@vger.kernel.org" <linux-bluetooth@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH] Bluetooth: SMP: reject out-of-order Pairing Confirm in SC
 mode
Thread-Topic: [PATCH] Bluetooth: SMP: reject out-of-order Pairing Confirm in
 SC mode
Thread-Index: Ad2UuaNMsR+gyGVoS5WIvzYYzIj0Pg==
Date: Fri, 25 Dec 2026 21:49:13 +0000
Message-ID:
 <PH1P110MB1363ED7015408FF732B405E6DA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=arescorporation.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH1P110MB1363:EE_|SA1P110MB1518:EE_
x-ms-office365-filtering-correlation-id: dedfd086-4021-4862-b130-08df62d0ea89
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|41320700013|261223233116899003|366016|1800799024|23010399003|56012099006|5023799004|6133799003|3023799007|261028144727099003|18002099003|38070700021|261022105027099003|261102123227099003|261022075727099003|261021121427099003|261026121527099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 f5BKsfFYMlMhs53QHq/EijO7aFGucXH/mfkq1IIYU44Pms5WFM3aQS9cniW/sz08H3j+04PjvIZbXCINYs2+i3skICAXIdYtv4JMrMu4bniuiGIdNNOZkKRg854YZcQs0sNmVZTeDOKz63uGdDRV92YoFSY2JAudiLNDe4mSBV+9i1iUoMYPYBfWDIpXjZVco0rlO2BZ6ShDXgDbAHqgY42ASMsye6MyfY4Z5AgZ/XDAvRJ7uawJUdobHZ4Q9/NIua5iXCSxWE07k6NLXgKCxih/smHz6LfmkzAvQt44NUZSl6IZbc59scjtF2mAZImKLGfXGbUuhHhGKhIY+ya5vCjlMXJbkGTH9deWKmfdHibCJtapz0rJd5fV153rzD1x4tKvAcwoqVdeVqBq3TEHoWXNrdTllhrzFa+x9md9actk+p0tj25q8Z3ZmxrsRpZ9GvUNR55hSSpnM+aMFAbSVCqEXoQDCV/Lmrd3NuSXrfrqf+5UexSIN8ukISNf8xnNkNo9/vUJ0WNKw+7+N6vZ39PnUrA2idvl9cbo2QX0US82igMC23NNHGRPou1ES2+dHdQE08kun3RVeEkQM8BnL1+qjYg+Ksm0MaNwCbrDdLoKUtzq28DOEGwYu8B1wgDZ3jG1jqFSHMj8GmeJ0iqLQFBdls2snMQ8n1C48t7A9uIIaXzPzvhH32fWcHwY5foerLjOj7P5fxmcL11U6lzTX/S7AJ6FU+8U5oZ2k8qWtNU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(41320700013)(261223233116899003)(366016)(1800799024)(23010399003)(56012099006)(5023799004)(6133799003)(3023799007)(261028144727099003)(18002099003)(38070700021)(261022105027099003)(261102123227099003)(261022075727099003)(261021121427099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?oGDnaPQa8abEluV7AyaIgEQOfqWLEq3CojSUxpVMc4UpkwJQ1Z9q0k1b8s2r?=
 =?us-ascii?Q?nvQezEJ1eO4jGwWgNOCW9utZC26rgGccWy7b4tDNZVulCkNaNLNWD3Qt4XCa?=
 =?us-ascii?Q?EOXmHjtJTm3MUBXw0mzTN4ry5BLR3mSYiv5W69ltTYDSoh3a14Pj3bxOKJ20?=
 =?us-ascii?Q?Vcc0606ap6lkdXMl+H6ZuJCE1Q/TQ+hUG+OxN25TVEuuZm5+BhSL5yxnsVY5?=
 =?us-ascii?Q?8ug4DT3IyACkNhM72Ea3lyATeQ0zUR+DC1f0p/QhDw9YFSFaaRPH/osy4Iro?=
 =?us-ascii?Q?gjO6uxM8DwUxBIraNPOB3ZX5dzcceDH/TcNyU7q/7ij+psut3pUUt89THYc4?=
 =?us-ascii?Q?nBw1EYsZ+K7xbsog96owKN11Nbv2pe+/am98Jw8te/S7ECXdWWNC8EgAkY/g?=
 =?us-ascii?Q?4Zo+OVyQxLTTM6KL/t6rv2AUProll8AGTGCANLzw2HZ9041HtD0JpoNP/lrV?=
 =?us-ascii?Q?oSiWCIgD+hMiqXC2RTVgqNOF2duDD7U/gLG+sF1itamPXAGq2ORBIy9VLmXv?=
 =?us-ascii?Q?+i9QH/5a3SVqlyYgpEees6QEmLMTz9v6XHoJRuNerSaa0+xaPggf9nkkhAxG?=
 =?us-ascii?Q?OWn9x0vGO9CFEaTxhfWbnfEbLybLJbbiymLixb42yoFuhOUC5FBx87TsLIpG?=
 =?us-ascii?Q?bVvRUFIu4I26r4EwHM9mi/WVN2leVXnrjp4w7L+auBdILhvADLwWGp9l+n9Q?=
 =?us-ascii?Q?a3/QaEVG2JL9eA2TRhhvRqWFv7aJ6VUtIieOXBqJX0Ufpuif/W+/I8Hlw8tj?=
 =?us-ascii?Q?0tAe5wYACKKgPfAxRjgZK0sxk/LL/KlZV2jqMvsjCFfzegDcyrWIMedVTOXN?=
 =?us-ascii?Q?r69jHaFSVubKSF28eCmjzxTjl7lOtqEIjTyPQNPRo5lZRMHHtNJA5akJww/z?=
 =?us-ascii?Q?lqZpRTUYANi6fI4lChV4Up8coyJ5lLFBBPHrzQGSTKYtK+g6FW0HJyz6W00Q?=
 =?us-ascii?Q?/d792aDVfOeVONht6OsoVRk3pL8dTHb4AzywKRwfmMFkIcNuuPg/lQ42a0TD?=
 =?us-ascii?Q?3SXycT+MDyv8Nja2C/o5kHgJlXxg2z1gEWVk65w7rke2Egx6w1FoFexWeEqv?=
 =?us-ascii?Q?LjUZKaw/pfEHEHICatG73084UfipRgop8MkxvT8pPDqofF9fqDZtF87yNdY/?=
 =?us-ascii?Q?qA+VKIqSZV5FLwpqt2a3AT5Wvx73TSF2jKErM0yAU9waw7vruAo1SW750KIg?=
 =?us-ascii?Q?Rx34URLCA12HLQ8S3nfS+EmS67ViF2gisE2oMnmR5ix8YtSiDR/EhBjEuQI3?=
 =?us-ascii?Q?S2UpCnLI7ij6aak61zUKLY8JNkWdcP5BOiZMOmGgk8X6L7He4Z80KuveQ9Em?=
 =?us-ascii?Q?su7thKRLV6vikO+/Of96HoZM2FiflGihrPIG9HKX6zhTr7t8a2GkjAccnEbw?=
 =?us-ascii?Q?ygiGoq2Cn7KWeeiyvFQ+JWBIYoj5qeRW+OvcUYnRhywUYH+bV4A607CJAb2+?=
 =?us-ascii?Q?vJ17xYIQnvO9/X7NaPUonsJCcmkMQA+xgPBJ8/izFSvF9JJ3dTAaYRfkAxfG?=
 =?us-ascii?Q?FYJyWNtj9mp3zlx/RYC21ROFPgq+693oMBcXyEYCcpt8le1U6lawI0I99vYM?=
 =?us-ascii?Q?5XmqySaAb8mEd1XJzx4NLXzxORnMAwco0oWJxZACA7WzviHuom+bz6Zd0AV1?=
 =?us-ascii?Q?vnn1dEKz0iW04/UfDFP24ZC7ZDL7tcRNFpqsoIubRuOM2Drnqq2OGiYCv5mq?=
 =?us-ascii?Q?5VeE5A=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: arescorporation.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: dedfd086-4021-4862-b130-08df62d0ea89
X-MS-Exchange-CrossTenant-originalarrivaltime: 25 Dec 2026 21:49:13.6915
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb73d9b-8318-4520-b9be-149aab393ed5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1P110MB1518

When acting as the SMP responder during a Secure Connections (SC)
pairing attempt, smp_cmd_pairing_req() arms SMP_CMD_PAIRING_CONFIRM
alongside SMP_CMD_PUBLIC_KEY before the peer's Public Key has been
received.

If an out-of-order Pairing Confirm arrives before SMP_FLAG_REMOTE_PK is
set, smp_cmd_pairing_confirm() invokes fixup_sc_false_positive(), which
clears SMP_FLAG_SC and restarts pairing using legacy TK=3D0 Just Works
when the local device has HCI_IO_NO_INPUT_OUTPUT and the peer did not
request MITM protection. This allows an active MITM or rogue initiator
to strip ECDH passive-eavesdropping protection while still reporting
BT_SECURITY_MEDIUM to userspace.

Remove fixup_sc_false_positive() and return SMP_UNSPECIFIED when a
Pairing Confirm arrives in SC mode before the remote Public Key has
been exchanged, while keeping SMP_CMD_PAIRING_CONFIRM armed so the
responder replies with Pairing Failed rather than silently dropping the
PDU.

Reported by Daniel Owens of ARES, Ron Edgerson of Amtrust, Cory Dunn
of Citizens Bank, Logan Coulson of RSM

Cc: stable@vger.kernel.org
Reported-by: Daniel Owens <dowens@arescorporation.com>
Signed-off-by: Daniel Owens <dowens@arescorporation.com>
---


diff --git a/net/bluetooth/smp.c b/net/bluetooth/smp.c
--- a/net/bluetooth/smp.c
+++ b/net/bluetooth/smp.c
@@ -1838,10 +1838,10 @@
=20
 	clear_bit(SMP_FLAG_INITIATOR, &smp->flags);
=20
-	/* Strictly speaking we shouldn't allow Pairing Confirm for the
-	 * SC case, however some implementations incorrectly copy RFU auth
-	 * req bits from our security request, which may create a false
-	 * positive SC enablement.
+	/* Pairing Confirm is only in order for a legacy pairing, but keep
+	 * accepting it for the SC case as well so that a peer sending it
+	 * out of order is answered with a Pairing Failed instead of having
+	 * the PDU silently dropped by smp_sig_channel().
 	 */
 	SMP_ALLOW_CMD(smp, SMP_CMD_PAIRING_CONFIRM);
=20
@@ -2043,47 +2043,6 @@
 	return 0;
 }
=20
-/* Work-around for some implementations that incorrectly copy RFU bits
- * from our security request and thereby create the impression that
- * we're doing SC when in fact the remote doesn't support it.
- */
-static int fixup_sc_false_positive(struct smp_chan *smp)
-{
-	struct l2cap_conn *conn =3D smp->conn;
-	struct hci_conn *hcon =3D conn->hcon;
-	struct hci_dev *hdev =3D hcon->hdev;
-	struct smp_cmd_pairing *req, *rsp;
-	u8 auth;
-
-	/* The issue is only observed when we're in responder role */
-	if (test_bit(SMP_FLAG_INITIATOR, &smp->flags))
-		return SMP_UNSPECIFIED;
-
-	if (hci_dev_test_flag(hdev, HCI_SC_ONLY)) {
-		bt_dev_err(hdev, "refusing legacy fallback in SC-only mode");
-		return SMP_UNSPECIFIED;
-	}
-
-	bt_dev_err(hdev, "trying to fall back to legacy SMP");
-
-	req =3D (void *) &smp->preq[1];
-	rsp =3D (void *) &smp->prsp[1];
-
-	/* Rebuild key dist flags which may have been cleared for SC */
-	smp->remote_key_dist =3D (req->init_key_dist & rsp->resp_key_dist);
-
-	auth =3D req->auth_req & AUTH_REQ_MASK(hdev);
-
-	if (tk_request(conn, 0, auth, rsp->io_capability, req->io_capability)) {
-		bt_dev_err(hdev, "failed to fall back to legacy SMP");
-		return SMP_UNSPECIFIED;
-	}
-
-	clear_bit(SMP_FLAG_SC, &smp->flags);
-
-	return 0;
-}
-
 static u8 smp_cmd_pairing_confirm(struct l2cap_conn *conn, struct sk_buff =
*skb)
 {
 	struct l2cap_chan *chan =3D conn->smp;
@@ -2102,17 +2061,22 @@
 	skb_pull(skb, sizeof(smp->pcnf));
=20
 	if (test_bit(SMP_FLAG_SC, &smp->flags)) {
-		int ret;
-
 		/* Public Key exchange must happen before any other steps */
 		if (test_bit(SMP_FLAG_REMOTE_PK, &smp->flags))
 			return sc_check_confirm(smp);
=20
+		/* A Pairing Confirm before the Public Key means the peer is
+		 * not following the SC procedure it asked for. Fail the
+		 * pairing rather than clearing SMP_FLAG_SC and restarting as
+		 * legacy: nothing about the peer is authenticated yet, and
+		 * the only legacy method such a restart could complete is
+		 * zero-TK Just Works, so the SC protection being negotiated
+		 * would be surrendered on the say-so of an unauthenticated
+		 * PDU.
+		 */
 		bt_dev_err(hdev, "Unexpected SMP Pairing Confirm");
=20
-		ret =3D fixup_sc_false_positive(smp);
-		if (ret)
-			return ret;
+		return SMP_UNSPECIFIED;
 	}
=20
 	if (test_bit(SMP_FLAG_INITIATOR, &smp->flags)) {
