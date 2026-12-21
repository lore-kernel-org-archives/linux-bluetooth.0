Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854680;
	b=Dpmg4bDUivGHEUS2CPAMCMkHuf0nFDC6ZaCvDFTCGH63dEwfJjEDHyNHmUpq9TSvZBn+
	 lsdB9M9GF6MNFZfo8Bh4ku1bUl64DDpoPksFkNMVdhLYFFi34q3ksE4m89XWlS6jKugys
	 zDue1FOfDlNUJFzt0YLScN6pI77S29CWvYtbPaA2GQhIqAbD67NV3rYzyUnX7C5m4r4JT
	 QHOqF4mXIZiOXrI7rkHbjMFyQrOyc3Ww+f475UcTlixR2X3sEzynFnkhII7ByfUeMWoA9
	 gjpqvAXKnAm+7SW4w+jImD5fwRviaepvoOUXZUPPpzAC/YuFnrvUxTaIUF8dUi9Eg0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=cqBqxSrnPCpT2cC2gYdQ/EwaDoFXZnZ9rmnM/fvV3Lo=;
	b=KMfoPlEpvIvR81GsukeNcm2+V8TEzAMc+Ex9V8O3p0gWlnqkpJiDFU3ETpWnB+73AeE9
	 A6llci2YtOvKvWpXt6LPOwjBNtO9mJc95zt13Spw8adY9ephf0DK+6d+3gVVZBLZ8VIkz
	 H8kCuDtcpwRkX/UpFlRK0tBsH9cqNpWNKUmAuPCEdmZDvvc12SuKfLq6KnQnU12XBgu+g
	 dfpvPjU8xb1hkK6qVNBW8sonkhJT5oaucQesiXRtIN+PXOYfupxch/n8Q1kV7d3tLTI78
	 Yp+cIqJI0OjGdc/ZlNVyQkCS52tbYdPPawK9M698d9NPQESuRbNubOKJIF7ObtG9iww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k7iZ6vvs;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74867606A31A
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 12:04:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74867606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k7iZ6vvs
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so36001445e9.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 04:04:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854679; x=1798459479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cqBqxSrnPCpT2cC2gYdQ/EwaDoFXZnZ9rmnM/fvV3Lo=;
        b=k7iZ6vvsidnXtKRqF67uKIJe8ffvSB+nVvCmBMf+cnN/3cryJFqxNhDb9nsYvhXtkY
         z9hDWC5OEfTfjnqq9oRNoN73BKzCiUF+JS/0Djn5iQCOXJhQaRBRRnHJQpbWBuncyqKS
         yfooluVrYXV14ktDhv78huuEycsk4umDmQQi7CTIKRU+8ryH9xm6doS6YEMrCpSZAT2f
         fTx/1BRqcKGqZZ3hnF5PIGM6Vnkc21K97MjrMJAmHTX3gi6+wrxvrKIqdTTYxpGimlcH
         Ld8SYnOYIjVaaAfc4a2OuWyZpBFuBnPcpXyXJ2UzlwtxIvpaA8fHS/AOlzg5Cmgg86Lk
         xP/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854679; x=1798459479;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cqBqxSrnPCpT2cC2gYdQ/EwaDoFXZnZ9rmnM/fvV3Lo=;
        b=opEpXFZh02V9jj1rwB+ork40RJePdD3vJtLTAlgVFER7C6UOHBzxNsRHNF2AXfcJ/U
         dmOlzHMYatAjszZpyY0j56wfEN6tUz28+C1EC2KPluzNf54ILnQFJEVA96VEzlOoScfh
         nv/3Y0un7H3+lbL9h1aYRutS3kveiY4U99avBydGeg3wEhrO/a3F9dlnV+gP3wJxjEZP
         7v559pVm0jcTP1tVlv6MxdyG+DbkFRrjm6z+ay9I+7fGUYxU8UZQ8uDtkboFkkeEzXke
         Piv/GRQ1IDK7yOkdRGiL/6yD/utIPPIrMawfrQy401lpzM1N3utICAAJuVahcd9JUIGU
         A1mA==
X-Gm-Message-State: AB4q+uGvGEiQJcFylmQ/ocCpX4QTtU4A0z1emxiWS7xSr3ZD7zBU567R
	Qn1QScR6jnZI8UYln28syPzST7J15ksgCbaHH7gp5zi8KMHzXaMbu70FcZyBdptnOOk=
X-Gm-Gg: AZFdTZe3f9Z8mOgdN3kTR0LRaAcRJ1iHrbfmWjY8ZyUoZcgx2dBc7SbPUhFY5Y7sHWE
	3tR7UoWWvDWomjj76fIkFHIJSXZNqoorkR0NkhxPviPut1iLNY16+Dn7ISZoYcqruyTB3lI3xd2
	yiYBE2G+PX7UHMHr3SS4EbAUbXfIHDi++Bqw0BXarX/n6crRDE3lVZAO20+8jbeVS5iQsFHc39G
	YUYVtDtLmLpoomWNTo0ZPwDuGltEESvCyU5lUcwS//749QuMLy04F3dzoZ2xCqbKym84UyRqz7i
	CxYPnM/2608nWpNnLJyh0HYuJN1LjJdlNJp0GVYhV91o/pXLXtyU+8keDnSHFQrGv2Z4FfA6z7r
	xsXgOMIC5aFxz0LsT7nPa/gEWtwwUBUi570OuvrnG25Dze0B6Exhm3Y7p46DAPyaDg8B1JUTx2b
	givqP5ocF3yD0f8p/WdSrln+RW9wBcS8GhWtuP1GVuIAnn7vidi5Y0sY4wdpQ0TcFEyUGKF5mY1
	ElTz8K1BEOHsBtEYpcckyg0LXb0qvQOr/HWUk0Vv/PbTFSFlrVqnVFLWMw0ozpv8lv5VDdLjciV
	A6pZcb/OQpGM+CYgiOBpuG+3taJ0TBiKIVKJsZj0/8N0WDwYWOZvY3iGc/3zmQ9d8gmVdLP2XCu
	q8n9XOIY3QWkO/6hgw7VgvkcljQtfxDSvJQZyi3YEJ1sX79mF/4OWMQ==
X-Received: by 2002:a05:600c:e551:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bdb2590182mr88140405e9.27.1797854678570;
        Mon, 21 Dec 2026 04:04:38 -0800 (PST)
Received: from laptop-noidea.. ([5.253.4.34])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm197499755e9.5.2026.12.21.04.04.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:04:38 -0800 (PST)
From: Juan Gallego Soler <jgallegohijo@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Juan Gallego Soler <jgallegohijo@gmail.com>
Subject: [PATCH BlueZ 1/2] shared/hog: Use Write Long for long Report values
Date: Mon, 21 Dec 2026 13:03:37 +0100
Message-ID: <20261221120338.89899-1-jgallegohijo@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Since the move to bt_gatt_client, Set Report and Output reports are
written with a single Write Request, so a Report value longer than
ATT_MTU - 3 octets is not sent: Set Report fails with ENOMEM and the
Output report is dropped. hog-lib wrote such values with Prepare Write
and Execute Write.

Write Report values longer than ATT_MTU - 3 octets with
bt_gatt_client_write_long_value. The setup of the Apple Pencil (1st
generation) includes a 22 octet Feature Report at an ATT_MTU of 23.

Fixes: c2f56f58b8b7 ("shared/hog: Add initial implementation")
Assisted-by: Claude:claude-opus-5-5
---
 src/shared/hog.c | 49 +++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 42 insertions(+), 7 deletions(-)

diff --git a/src/shared/hog.c b/src/shared/hog.c
index 1ef886e42..bf86f1dee 100644
--- a/src/shared/hog.c
+++ b/src/shared/hog.c
@@ -588,12 +588,36 @@ static void output_written_cb(bool success, uint8_t att_ecode,
 		DBG(hog, "Write output report failed: 0x%02x", att_ecode);
 }
 
+/*
+ * A Write Request carries at most ATT_MTU - 3 octets of value, a longer
+ * Report value has to be written with Prepare Write and Execute Write.
+ */
+static bool report_needs_long_write(struct bt_hog *hog, size_t size)
+{
+	return size > (size_t) bt_gatt_client_get_mtu(hog->client) - 3;
+}
+
+static void output_written_long_cb(bool success, bool reliable_error,
+					uint8_t att_ecode, void *user_data)
+{
+	output_written_cb(success, att_ecode, user_data);
+}
+
 static void write_output(struct bt_hog *hog, struct report *report,
 					const uint8_t *data, size_t size)
 {
-	if (!bt_gatt_client_write_value(hog->client, report->value_handle,
-					data, size, output_written_cb, hog,
-					NULL))
+	unsigned int id;
+
+	if (report_needs_long_write(hog, size))
+		id = bt_gatt_client_write_long_value(hog->client, false,
+					report->value_handle, 0, data, size,
+					output_written_long_cb, hog, NULL);
+	else
+		id = bt_gatt_client_write_value(hog->client,
+					report->value_handle, data, size,
+					output_written_cb, hog, NULL);
+
+	if (!id)
 		DBG(hog, "Could not write report 0x%04x",
 						report->value_handle);
 }
@@ -706,6 +730,12 @@ static void set_report_cb(bool success, uint8_t att_ecode, void *user_data)
 	set_report_reply(hog, success ? 0 : att_ecode);
 }
 
+static void set_report_long_cb(bool success, bool reliable_error,
+					uint8_t att_ecode, void *user_data)
+{
+	set_report_cb(success, att_ecode, user_data);
+}
+
 static void set_report(struct uhid_event *ev, void *user_data)
 {
 	struct bt_hog *hog = user_data;
@@ -747,10 +777,15 @@ static void set_report(struct uhid_event *ev, void *user_data)
 	DBG(hog, "Sending report type %d ID %d to handle 0x%X", report->type,
 				report->id, report->value_handle);
 
-	hog->setrep_att = bt_gatt_client_write_value(hog->client,
-						report->value_handle,
-						data, size, set_report_cb,
-						hog, NULL);
+	if (report_needs_long_write(hog, size))
+		hog->setrep_att = bt_gatt_client_write_long_value(hog->client,
+					false, report->value_handle, 0,
+					data, size, set_report_long_cb,
+					hog, NULL);
+	else
+		hog->setrep_att = bt_gatt_client_write_value(hog->client,
+					report->value_handle, data, size,
+					set_report_cb, hog, NULL);
 	if (!hog->setrep_att)
 		set_report_reply(hog, ENOMEM);
 }
-- 
2.43.0

