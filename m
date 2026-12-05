Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452174;
	b=WihgTKhvhMqqWQKN/YxOTg2UHCYQdgeMXeP5EdP+FqtnAo82lpQZiAlNtxT441bNq2UY
	 kzCCk97VTJJWFddb8ErRkcPmsoCrLj3oyaPWQeWy+QDPxMcruWZ6fL1W+MPA/0SMPslcp
	 JL1yfcDXUQFWhJOe5N7NTv17DBpEmK3TzCa6jR3z8Pl4mUOafB+GMQIwKzLlJ717JgHHn
	 ptpWPc0zOo4D5MFjmtd1CRWdxlouMhlwGcYP/IwdThjvYA1kMe1+vGKGsaTu8VM29Vl72
	 qIW7hlDQXiNcRgIyol3g7tJy599cyiucZ35bQxJP25Dhep39y0Lr0mv9T2xtqkz9tNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kPE5nh70Im/iBbQfG15bbWThGDgBs23MTTysZig4gXk=;
	b=ELUUleO3jMq3VcxxQz+LNW9sZSFnRF+aY5wSQcWwlj4DxMEdApjTd4x2HxhOLzYFqbTw
	 JONl7vXI4TooRTBM7G6FuWzfy7c+sRJABFMFR25TX0hyrvu+V9t0XIIgp1mPpWAjZ3OhH
	 oBpiWdiVA0loBG5gzZkoPrMXCyxiIEe8aoSz5vYc6jqw0CPr+6ZhixX4gGx2ISstnvC7/
	 Ukkc+6CVY6vqqBUP1zlw/cbZttLKW4l0J6BJ6NDYFr7wBTrwrt4VPwQxJYUzVq+LcvBEd
	 TWRYP98xtpYoNHlNVLsb22qB5SQmmsRCgI+UfJOYFL8uxhDm7hQCF7nTo1BBoSEkqmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m9H5zJ1G;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E12606A322
	for <linux-bluetooth@vger.kernel.org>; Sat,  5 Dec 2026 06:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E12606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m9H5zJ1G
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1410182f8f.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 22:29:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452172; x=1797056972; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kPE5nh70Im/iBbQfG15bbWThGDgBs23MTTysZig4gXk=;
        b=m9H5zJ1Gug7+m55HjgA3NvDuPUljsYGpnOf1oTfECeOFoOwVMmmiMUiXyf+QHQXD1d
         bwwvj+6I+bZPUEWvaoo6GhEokQk2jcXpom72TbAcslm7GIZjaDOvbAzNnwDD1rBApL18
         4+qwlEXR2471E43tsaNicc5QRJCTPfK3GL0DMubyKw5PDwxU2qBKF4+KRTFYg3JL3prF
         0yxUBn7VJV9ul8CvAPSzBwaOgAgHGDdhG4GLEfRGK3Lcz2Ln5qlMRLFC62cWV8F00oPs
         BGeU7QRVbypQ46uzt4+ga0GfyReIF2kD8VZnw/GnLhfAD2vHjdntdhWgvbBIvPryIZj2
         XJMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452172; x=1797056972;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kPE5nh70Im/iBbQfG15bbWThGDgBs23MTTysZig4gXk=;
        b=Xae/96/OhZIZqw92zOGLNfCVOl7pLE0oz96pyOS3I82kx0gnIxdkM7G0gAjETZPokk
         yf3lv4w4xRV3iOu3jL/WnXvS+YqU1SitJdBqnfOlW6nORdZ3CqM9i1vjfbFSz/TC2tZl
         i+FMv033NCD1ivPGnVjqEAwZFP2iPG15yXZOZo4bo4v0+B4ZGRTZtPaBU8lHHtgT4rGt
         7DwoycNzF2WveW7jDCXifAOzC9DGeZHKihIoutFuzhB7B0122Qp8DZ09oIQ9Gf/4e2D6
         qpto48Zvrbo9uo3FHGqT5ioNF1gc9mRVaNj+e7q5CTRujnsuCo16s9R8JAzx9B3mjZ7k
         QxtA==
X-Gm-Message-State: AB4q+uFJuuy0vOT0pueLplAxGzsAfh6J6XKBxs8dia9xmEC1Tu67vAKF
	YSf7HyVG5Mv5tBUn+FW8ki1dh82oJ3EakReTLcSLGe2W4t8SDeeolwf12zyLHw==
X-Gm-Gg: AZFdTZcXDHfJTn/eYlaYbEKY91L7mZuoId9MOVZmmGpzCQxWxrshwUpdY/v/1wSKpH1
	eOoqrImWFaYVlefeoMj7zKfpFkD6ivSGRYDaQLSaoEa07QahrgNltJ4i92V9hx5TwpM4nV8zQi8
	aHWLV6Tumg86hmQRkQm14XKgMQUNoDn9iT0eV+xjKQHWJ6zycGttHe2dBWr3oAZCxU/wf1Ewwd/
	xWeDhyqhq6Fc6dLzkwLC6vZJLfyHOPbSExmQaTbVmHizDfmUr/WD0c6RHjEoUJkrMx2qe8BAh6Q
	+Ovl8zn+q9HVfV8qd07a+3UNJOIGBPufMiD5kJYTj6fCuon60LO+TxrVcNSPFrX7l6z5F6QogMn
	81BOam2MKV2OO/0dc/r3MU+GOsOeifgLCeZpB1wTgsdQ/rH1jCPwkbH78y4VyXMk1pAyrAKSVME
	axGvFOpS6otl6r9+IdgkEWmI1dJsqecvEKVwvzDDRi8xBNIHL0nvSGexWepAg9xO+N5Yp7LuMvu
	R4XRLSf0AzxSMpRhSbNBWVz6n0zpXDs74Q5TV7K4dCcVY9LI2yIDSPqJ4DphkEheOirjYtYsBUQ
	9eAOO+PsqbG+TDSwWUvApTZKS7M3sulWHICZqjjjARJrwMf5voxysEQXbMHsTk7moqtBY+VItto
	7+HOaCY9wOS11UwlRlI1pBSHuQZNDuU5FfF88EuF0lP/EtCW2IjgDD4i5565f29h6+tl3r9C8PF
	Tp/Iq9E4WO3fiy+cJOilJ2IUBWIUJF08UJhfqivQINGIAf2+L+pOwdKg==
X-Received: by 2002:a5d:5e8b:0:b0:491:92e5:b5c2 with SMTP id ffacd0b85a97d-4d1e89e595emr7579590f8f.15.1796452171913;
        Fri, 04 Dec 2026 22:29:31 -0800 (PST)
Received: from localhost.localdomain (vc-gp-n-105-242-225-124.umts.vodacom.co.za. [105.242.225.124])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17426825csm9149836f8f.46.2026.12.04.22.29.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 22:29:31 -0800 (PST)
From: "C.Lee Taylor" <clintonlee.taylor@gmail.com>
X-Google-Original-From: "C.Lee Taylor" <clinton.lee.taylor@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: "C.Lee Taylor" <clinton.lee.taylor@gmail.com>
Subject: [PATCH BlueZ v2] device: Don't rewrite unchanged cache on removal
Date: Sat,  5 Dec 2026 08:29:26 +0200
Message-ID: <20261205062926.65953-1-clinton.lee.taylor@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204094926.24428-1-clinton.lee.taylor@gmail.com>
References: <20261204094926.24428-1-clinton.lee.taylor@gmail.com>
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

When a temporary device is removed (remove_temporary_devices() once
discovery has stopped), device_remove_stored() loads cache/<peer>,
removes the ServiceRecords, Attributes and Endpoints groups and writes
the file back with g_file_set_contents(), even when none of those groups
existed. That is the normal case for a device that was only seen while
discovering: its cache file holds just the cached name. Each write is a
temporary file, fsync(), a rename and a directory fsync() on the main
loop, once per expiring device.

On slow storage, such as a microSD card, one fsync() can take most of a
second, and nothing else runs on the main loop meanwhile. On a Raspberry
Pi 4, HID over GATT input reports from a connected gamepad were held
back for up to 0.95 s and then delivered to uhid in one burst. strace -T
of bluetoothd during one such stall, removing an unrelated nearby device
that was never connected:

  fsync(28</var/lib/bluetooth/.../cache/<peer>.WFDQZ3>) = 0 <0.677583>

Only rewrite the file when a group was actually removed. An empty file
is still unlinked as before.
---
v2: Shorten the strace line in the commit message to fit checkpatch's
    75-column limit; no code changes.

 src/device.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/src/device.c b/src/device.c
index 720b4af69..27b7d6709 100644
--- a/src/device.c
+++ b/src/device.c
@@ -5590,6 +5590,7 @@ static void device_remove_stored(struct btd_device *device)
 	GError *gerr = NULL;
 	char *data;
 	gsize length = 0;
+	gboolean changed = FALSE;
 
 	if (device->bredr_state.bonded)
 		device_remove_bonding(device, BDADDR_BREDR);
@@ -5620,20 +5621,24 @@ static void device_remove_stored(struct btd_device *device)
 		g_key_file_free(key_file);
 		return;
 	}
-	g_key_file_remove_group(key_file, "ServiceRecords", NULL);
-	g_key_file_remove_group(key_file, "Attributes", NULL);
-	g_key_file_remove_group(key_file, "Endpoints", NULL);
+	changed |= g_key_file_remove_group(key_file, "ServiceRecords", NULL);
+	changed |= g_key_file_remove_group(key_file, "Attributes", NULL);
+	changed |= g_key_file_remove_group(key_file, "Endpoints", NULL);
 
 	data = g_key_file_to_data(key_file, &length, NULL);
-	if (length > 0) {
+	if (length == 0) {
+		unlink(filename);
+	} else if (changed) {
+		/* Only rewrite the file if a group was removed: a device that
+		 * was only seen while discovering has nothing to drop, and
+		 * g_file_set_contents() fsyncs on the main loop.
+		 */
 		create_file(filename, 0600);
 		if (!g_file_set_contents(filename, data, length, &gerr)) {
 			error("Unable set contents for %s: (%s)", filename,
 								gerr->message);
 			g_error_free(gerr);
 		}
-	} else {
-		unlink(filename);
 	}
 
 	g_free(data);
-- 
2.56.1

