Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798675141;
	b=2yuquuJJxxkvjyAAmtMW2EWGCR14l6Wg6h+fo0t2eHUAJAokgyMmiC0RevXqt/kQL+p+
	 s1UGbxJQ1pWaDLDji6fAqg+6Majz5vlzPBm8e3zcxCnkuF+JeLXljRPMFPRuSdsy+UgDe
	 VElAcbZU3KFB+nwq8jwJo7Eva4PlWjXdYiRndukVEQX4eHng6C2NfmMLAPKTPAM2bYN/6
	 ckmpyG+F6cMyxWUhOs3f2ZEhOTVI/z+8wv8LQO8rWUMKwm4CgezFTra0LgFwdk/2eTnAP
	 HuuoDNa5iWzVRRKiaW6CuRoupymjXUvWDXiHLP/gzmSoL4ewrPhdu6lq7+DuQl/OUJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798675141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XTmyYh8dhpdH609sVboejIY4Xqe3j5RRy9liAdbPses=;
	b=Wi8lxr/C67XEK59VtTnoiHQTQLSNQnrczyE+OzXtVN3u6SPORLAaeYnA7Lfj1/kP3aUN
	 cbCU9i63e/drSLDgxcN4SZY1vryxl9PG6ocAaiDuk24LDV90SNusMJgouRUVzf+78ii3E
	 OMFRega8+WJV7kG6BblhyJZd03rb1gZ0rgkevy3SQyyJbUqNV+zjo0M6BC+kLk0y7zha+
	 eRxrgZP3y/s1aR/bXO+M5Dmzsk95TsLL3HoulfVpklbVJNFxN0pol7fxNFxhtWqWSYhB5
	 slEG0Z96roYlWl0FA6m+RByKsszfX3GWioe5FYQXRwzCoWZwHV9hK02jxJ5Jq1Y3CsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgCRCh5c;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF7FE606A689
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 23:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF7FE606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgCRCh5c
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bf3f0d44e6so12524965e9.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 15:59:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798675139; x=1799279939; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XTmyYh8dhpdH609sVboejIY4Xqe3j5RRy9liAdbPses=;
        b=QgCRCh5caf19UBfT4WcagWdbS/oZTmLG+MvNa1wPpdcGaYZCHjbMfnDVC29iUo+krY
         x4iriXoihUWWeujHSZMAbzOJaj+aFYhLCuN/IxvGmhX/sElfFpcy8EfucWzoZFHHp0jK
         XvUpPEEVJ5dFrcabCV+1fy4qN1erYEzbbC/LjftizQE2JEuH5pwnjzTW4xfvhDNR7x6Z
         ypjK/f580h9+z6yMydWJd4jiHdXV11gswIEXLPuqQOFaUpt3wNrU8gbuamBU1bP2mrOt
         ToGRzNGkfXJX8VewjrtWrFMWdX9fbPTelAFlhtMOdvnnHez6hV/ivl458gE0y90msIGS
         eHnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798675139; x=1799279939;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XTmyYh8dhpdH609sVboejIY4Xqe3j5RRy9liAdbPses=;
        b=dUc37CfBzUwwiSUeT02BWeBeaLJJVJuNLahd4iNhR4VHrh0vtASD8Jr5MeWOouPb8n
         f0q+bHXIlSmdBh+DneY+1NfioQC0gLtlGI6HwGbhCwN9/XItlBQevtAmOeTgHVHqLt4+
         KqqFbuDOBhugt55+jujyi7lPqdIE/qkzWjuPmcZI7BNGSAZLks3XvGg7HPgf0e3F+gMQ
         K+FtounLE8gFIIDjtaJWVXk9isJ6+TV6nQwJz7+kPbIAsyYiTE0IzJgGVVQrLUShqlkN
         MfsAWQXAzcvnNYY9RFbe/LyLsatkZXa6RVM9jGeINFyWO+buU45G+o7tv/oSPsLdPP/R
         R3Zw==
X-Gm-Message-State: AB4q+uHSAQ7xbLY99Wtfaqi3y6KrYgJaBKJk/Hr5lGPH6SA3WXtV48vg
	SFiN/d3GMwL4hunztfZJdjIx9IIzMaBo7Q0SQWlNc8P8mR/ywMGnbsA2lBqZQtKA3IM=
X-Gm-Gg: AZFdTZf6MnAAfClLZzQ9ZJ56kkYs8IGC7uBET2DNPzQh7r0y1xdJYTJyvYvwzfVRJTx
	WqcXbTS49MadR9jKuyi/7QjPerMR6rXoilYCiivnbZdmkruWxA5L+4oUbZUEvHT8IuMiy+J8IU/
	mD2lsxOdpfgV/1kTa7gjUbLyoL7FsW68oT+htKEZu7imkqoXv7cfhzgJ5omr3z2U1weXPiUKgJj
	sCvzUHA94qBrWZ9wlZUpCIl5+DsBLIL6jlHkHvFVyOhiLChJiHFNjpdRiHTH5xhrcmY+zmvdu3s
	nSKV8vbo7tl2b73QAHO1uhfSR3NImDDkDsjW3qoGc4ZxT/lzZQSwlyiIfbBQjq/M52Ov7b5zmtL
	blYWcwieDlS+Cbg78qKNcydiCy4R66nPwmlXPs917BUrmoGXJoHeOVxT2wcS0E0075pV3py/drc
	X9Uo7QzC9NXmrpOp/GLxgUmGDRBU3vetNeb3GJIN6ESi0QboreqA0D/nlMc+MXqblifdOBMdubY
	yv0CYr+ma16sYX6f2NtsZVpweDuZAVA6J8HKwuL0wvJzFhIAS03fKfqUaMD8MQROI/L8QDfnFIJ
	VzxJUsRm3nDVTSnIGmLjSyPtx4knvw3hXzT6eerKcz4FO7JjWGx9FqskmVRDpjSjKbHRahl14jY
	7BpCv38aYSXfUxAjE12jF59RguqFMIP6e/ymubYso2nDiCkLpBmt05w==
X-Received: by 2002:a05:600c:3509:b0:4bf:3937:a92 with SMTP id 5b1f17b1804b1-4bf39370bc8mr159781905e9.9.1798675139260;
        Wed, 30 Dec 2026 15:58:59 -0800 (PST)
Received: from laptop-noidea.tailb97658.ts.net ([5.253.4.34])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm872603555e9.3.2026.12.30.15.58.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 15:58:58 -0800 (PST)
From: Juan Gallego Soler <jgallegohijo@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Juan Gallego Soler <jgallegohijo@gmail.com>
Subject: [PATCH BlueZ v2 4/6] shared/hog: Don't report success for failed Get/Set Report
Date: Thu, 31 Dec 2026 00:56:46 +0100
Message-ID: <20261230235648.13741-5-jgallegohijo@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230235648.13741-1-jgallegohijo@gmail.com>
References: <20261221120338.89899-1-jgallegohijo@gmail.com>
 <20261230235648.13741-1-jgallegohijo@gmail.com>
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

bt_gatt_client completes a request that fails locally, for instance
when it cannot send the next PDU of a long write, with an ATT error
code of 0. Get Report and Set Report pass the ATT error code as the
status of the reply, so such a failure is reported to uHID as success.

Reply with EIO when a failed request has no ATT error code.

Assisted-by: Claude:claude-opus-5-5
---
 src/shared/hog.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/src/shared/hog.c b/src/shared/hog.c
index 1ef886e42..2bd718391 100644
--- a/src/shared/hog.c
+++ b/src/shared/hog.c
@@ -699,11 +699,15 @@ static void set_report_reply(struct bt_hog *hog, uint8_t status)
 static void set_report_cb(bool success, uint8_t att_ecode, void *user_data)
 {
 	struct bt_hog *hog = user_data;
+	uint8_t status = 0;
 
-	if (!success)
+	if (!success) {
 		DBG(hog, "Error setting Report value: 0x%02x", att_ecode);
+		/* A local failure has no ATT error code */
+		status = att_ecode ? : EIO;
+	}
 
-	set_report_reply(hog, success ? 0 : att_ecode);
+	set_report_reply(hog, status);
 }
 
 static void set_report(struct uhid_event *ev, void *user_data)
@@ -778,7 +782,8 @@ static void get_report_cb(bool success, uint8_t att_ecode,
 
 	if (!success) {
 		DBG(hog, "Error reading Report value: 0x%02x", att_ecode);
-		status = att_ecode;
+		/* A local failure has no ATT error code */
+		status = att_ecode ? : EIO;
 	} else if (!length) {
 		DBG(hog, "Error reading Report, length %d", length);
 		status = EIO;
-- 
2.43.0

