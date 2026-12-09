Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807112;
	b=UV/cZkgJCWQnyeWTPpHW0jwrp2FBQbVCiEmV6bUeyOtfVnQ2Rx/p2FGA7tdroaeeMXqe
	 A78yG2ZtweCp9G4UEIa19953XLhN3Ns4crvOt1oyHJ8h+o2NQNutCRltB+qH8nID8hBmo
	 ExYwKCZvbEFx+fdp3sSFhkGawTFW4aByeIVPsYpH/qPyHu9J0YoMjn9qiqJxP+iiAJWU5
	 lXpJw9hwyzQ5bEutcWCWy7YZedEdkPFEf+dKijfhFco+6VJIn6HrCTxcJuODNTQA6jWSU
	 3Iu2fiFiwjioaAnATBlSb7yYyHeaNmKdwtqVjbn1eHICATbVLbbl//4z6tC3yXdH6hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=frWZluJCxDcvEuRTRmMJ2RDk7GtCIT5seSGJt33MSwo=;
	b=UZZXVnonYpaKwb5Bz974NmqalAHKNgHDHngVT0Ks7RnGGeMUTsomxfWyxyZuYio42s23
	 ObJXGw4aCUOxiNqM4zrQNEBhiA2/CdWe5m7+VOfGAOcxzsuj+zlGZXCQVdBYD3tr3Gwo/
	 KzcWImcrRCDRlQfgETFYw034TbAyPXIk0GtfJFnRE/7lCnEB525lnCHZY8///IeY9/2wC
	 v4TQhFyItQwE4wc2FlnggiE4TLCHbjiSMqU45qjfKt7hoBguFj3Q4LU5EtAGnsurS3Mm5
	 tKhzC7dntl+oqZK2x43dcnD1AGdKfq5d39iQVAtoEFpmxoKVTB9v5cMa8dgl1Twri0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qy3uIevO;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD69606A32F
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 09:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AD69606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qy3uIevO
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48df160bb9cso28253f8f.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 01:05:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807110; x=1797411910; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=frWZluJCxDcvEuRTRmMJ2RDk7GtCIT5seSGJt33MSwo=;
        b=Qy3uIevOWOVXvjBDLu7Wq/UKTeMbTgDj1ZOZ2TJQZVc51iaHIshLaELJLIL2Y5KckK
         Izf/I/kn9n4Sy8y9KTXukMdowHtenWmuvRg3fcNPFgCkbkbbElXIK5ut4s6Qs9mc7wrq
         8jvOlYikrh0vvxUN2EzTd1P3a8j6Yu8Uo/uVrvSUCFYL36khan0Q4/T9V92UAam2C2bE
         jTsM7TZJBTiQhHOzxyGhB5b/J9/sreZN/AS1Boyk5/hxXBBOsfJt2oOzerNrkZ3N4B16
         yk50+Ns+lR9hl8/kcF7qr6lxfyqcoO2HRLIeGd0Cu/4DWsnMV61jhfKQaWSluKDo+FuI
         b8Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807110; x=1797411910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=frWZluJCxDcvEuRTRmMJ2RDk7GtCIT5seSGJt33MSwo=;
        b=ZSAbhP/TIjzC+kKHqteVb30qOeigth1I0+KdhPFit4OEKT0mx9gETEdK1Ukw1YH0hg
         bPb1MsSHmP7sp9ibRa9m2V+PIe0FommtovDRVXlCaDunKSNESRfWSJ6Eu9gRM83MvWr3
         KPNmmsEPIDMjfEh4KjZYBANuhC+s44tMeMaBRK+cTMJBOp2Smg2yQwGQ338CdtFTf3Nm
         HkiL4rabD3m+iWDJFZo72mTV2fbSvpDIRePbp9e2zFpRJev7wv+KJK+kj+scNZnu3E1H
         gRV/O3RVpcfj7M+VzDphaO/ufDD2gWKtbjSFU5PxHNMUnYPdjLNGJIJ5MG+wFaKqd/9J
         DR1Q==
X-Gm-Message-State: AB4q+uGEobhnE86ygtjEuFcUK3/pzuHDLM7SksfOdniRM9bx6dCcBbCL
	y9hv4ym57Q6G7AjVwJhDzynL8H6AuHWL+b3fHHNZBp9AdEwZJRZFmr0uhEc3VY4BY5I=
X-Gm-Gg: AZFdTZcXY+rhfJDvkyjZCQYzFZ30riOmrUG2xpNGhuFlgLRoVBT3sExTH01xj5bN5mJ
	Pcx9heQvSl2TNS5eds/oDyAtAqZIKclzEB7NkjppBlZN/2gwkVJNmv+nMUB11Y1K77lVl9bpoy0
	EweHIbGeOYQcgyvCVcvNTQAz6/I5paz9t2itWAkXr4np4iOvmGImHEyG1pTzFuFOkREdL1AHtvv
	b02YJqObVIG5T1MiFm7Fxux5m8Ojvig1/OymjcEG7+fw7jmyBMRCg5iNi+fNIm9kKwkwX45cd1k
	7RyPHl1A0+cQHUCw7KEyqCCdOHNRG3JAHImexsxzSFyjspxDjcSmgDa80NrxWOEYoALl8vrYM7j
	sXQxH3bh2TJDcIe+xdmqgULAvADhbotXka1pyF0ppI2k3npTbf71AwS2dNhmbwpY7MkC71LKbgI
	nwxKzuwfgxOTiDqQIKupJP5UUm5SpE2/jifiz4gXPdPduFwCQ/RyByPWNioDIsDT4obDIxIKsdA
	YYcyDhmCcI47+TI5OPctty/EyRc7+DNemdrN8ArXr6zMKiobD+m+8XxNBv/UJ/ub73k1/QTfhQt
	8cNdci2hNqR60PjNTZaICD05166XcrR9uVM=
X-Received: by 2002:a05:6000:4807:b0:48d:f4e6:7b2 with SMTP id ffacd0b85a97d-4e0f72cc03cmr1289397f8f.3.1796807109581;
        Wed, 09 Dec 2026 01:05:09 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm4719519f8f.28.2026.12.09.01.05.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:05:09 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v6 14/14] iso-tester: Add Remove Advertising tests for a BIG
Date: Wed,  9 Dec 2026 10:04:49 +0100
Message-ID: <20261209090449.175073-15-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209090449.175073-1-rolandschober1968@gmail.com>
References: <20261209090449.175073-1-rolandschober1968@gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Remove Advertising is refused with Busy for the advertising instance
of a BIG, and for all instances while one of them is that of a BIG.
The advertising set carries the periodic advertising of the BIG and
is removed when the BIG is terminated.

Assisted-by: Claude:claude-fable-5-2
---
 tools/iso-tester.c | 60 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)

diff --git a/tools/iso-tester.c b/tools/iso-tester.c
index bfc905643..6255e14c3 100644
--- a/tools/iso-tester.c
+++ b/tools/iso-tester.c
@@ -697,6 +697,7 @@ struct iso_client_data {
 	bool pa_bind;
 	bool big;
 	bool terminate;
+	const uint8_t *remove_adv;
 
 	/* Enable BT_PKT_SEQNUM for RX packet sequence numbers */
 	bool pkt_seqnum;
@@ -2141,6 +2142,30 @@ static const struct iso_client_data bcast_1_1_16_2_1_send = {
 	.base_len = sizeof(base_lc3_16_2_1),
 };
 
+/* Remove Advertising for the instance of a BIG, and for all instances */
+static const uint8_t remove_adv_instance_1[] = { 0x01 };
+static const uint8_t remove_adv_all[] = { 0x00 };
+
+static const struct iso_client_data bcast_1_1_16_2_1_remove_adv = {
+	.qos = QOS_OUT_1_1_16_2_1,
+	.expect_err = 0,
+	.send = &send_16_2_1,
+	.bcast = true,
+	.base = base_lc3_16_2_1,
+	.base_len = sizeof(base_lc3_16_2_1),
+	.remove_adv = remove_adv_instance_1,
+};
+
+static const struct iso_client_data bcast_1_1_16_2_1_remove_adv_all = {
+	.qos = QOS_OUT_1_1_16_2_1,
+	.expect_err = 0,
+	.send = &send_16_2_1,
+	.bcast = true,
+	.base = base_lc3_16_2_1,
+	.base_len = sizeof(base_lc3_16_2_1),
+	.remove_adv = remove_adv_all,
+};
+
 static const struct iso_client_data bcast_16_2_1_send_sid = {
 	.qos = QOS_OUT_16_2_1,
 	.expect_err = 0,
@@ -3786,6 +3811,24 @@ static void iso_send_data(struct test_data *data, struct tester_io *io)
 	data->step++;
 }
 
+/* The advertising set of a BIG carries its periodic advertising: it is not
+ * removed while the BIG is there.
+ */
+static void remove_adv_callback(uint8_t status, uint16_t length,
+					const void *param, void *user_data)
+{
+	tester_print("Remove Advertising: %s (0x%02x)", mgmt_errstr(status),
+								status);
+
+	if (status != MGMT_STATUS_BUSY) {
+		tester_warn("Expected status 0x%02x", MGMT_STATUS_BUSY);
+		tester_test_failed();
+		return;
+	}
+
+	tester_test_passed();
+}
+
 static bool iso_pollout(struct tester_io *io, uint32_t cond,
 				void *user_data)
 {
@@ -3816,6 +3859,15 @@ static bool iso_pollout(struct tester_io *io, uint32_t cond,
 	if (isodata->bcast) {
 		if (isodata->past)
 			return false;
+
+		if (isodata->remove_adv) {
+			mgmt_send(data->mgmt, MGMT_OP_REMOVE_ADVERTISING,
+					data->mgmt_index, 1,
+					isodata->remove_adv,
+					remove_adv_callback, NULL, NULL);
+			return false;
+		}
+
 		tester_test_passed();
 		return false;
 	}
@@ -5705,6 +5757,14 @@ int main(int argc, char *argv[])
 							&bcast_1_1_16_2_1_send,
 							setup_powered,
 							test_bcast);
+	test_iso("ISO Broadcaster Remove Advertising - Busy",
+						&bcast_1_1_16_2_1_remove_adv,
+						setup_powered,
+						test_bcast);
+	test_iso("ISO Broadcaster Remove Advertising all - Busy",
+					&bcast_1_1_16_2_1_remove_adv_all,
+					setup_powered,
+					test_bcast);
 	test_iso("ISO Broadcaster SID auto - Success", &bcast_16_2_1_send_sid,
 							setup_powered,
 							test_bcast);
-- 
2.47.3

