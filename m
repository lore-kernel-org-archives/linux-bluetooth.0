Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263295;
	b=EYqIR3+lH2BYV+xyP10t/+fXmW9f30zr81QrSucm2Cc+g5aLItAmXh/nXovoYhsEdI+8
	 bcYX96Jh4Np7ZJ/wypQIHpUeZ5JwAfMa8qD8Fzvhfv5AaA0gLj+gmghdBCFTkBmr34im3
	 XZOOWe4SSy6NRJS66oQI+YVsT1/ypy10s/mTzgEm3VuA4E2/h3/gZs/5n28e3ES5fqI9j
	 iGZ5Cr4OnXjejRjnV58yykhWGyXtig1qkQrvTQvsaHRQep+CyEHECyNTc8A8cR+gGxFIR
	 6Q79omwgxSYJW+MOEDs07cbWYbckvQhB2WA9ziYE1Fu/KWlB9eltq7K1DfbIO2o7u/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ea23v8UanG61UqL6WMKJuxkQ4u2pll7fwRVHxFhsQUA=;
	b=DXIFBuhWyHwTYRjHaSyGJeb7viYw8xQBMTRzV1v1GMTYpGe5sfh1lv4prl6wYrRPu8fi
	 vtTtxB9lo3zNzNVzhQZPw/X5hcP7yDMVUNdbEKdGY/ujAqHdCG30Rwz2G/2pKy0S4qR8l
	 B585D5H9ARy6nN14j1ibfmN8nd8yBaExfOx6KpCG+gdUgJQRMkEm1oHC44BmBzxQllfCF
	 IQ8WlTYAUa/DjFiTu0sD0HT6LdiofVjlVXlplrJ5YH9WZLiJYhRiq40OYpOuEpy363OAR
	 o9axORQC2GG0Q1L1n+iEEQABDRLXS2cuTjKm5LZ0ytVkC0bUKAxjPTr2vAMR2VG7cPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p31Y5BMI;
	arc=none smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90952606A334
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 15:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90952606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p31Y5BMI
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-990a39ba4fbso936826241.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 07:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797263294; x=1797868094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ea23v8UanG61UqL6WMKJuxkQ4u2pll7fwRVHxFhsQUA=;
        b=p31Y5BMIKFMqflDl6HmBFYU5j0NSpne0SCrOLnRxgSp+H2jBgDa8cdKA1+VG1R/LzR
         KBssA6TZQWrWrWdfANHil39CaKVEE+qwS0bCWNzgm5N7gksAz7YEulDdZcywDnVGLFji
         ZbRvcYHKixEgVqR2CIM3yVu9pCNiYLT33uA49g32Rus7VY9igsq2WLBXqIzGe9SLm1Vl
         VMHn+lOXAj1zKMbASZwKxGcPWzF76uBEmctzxZ8rTm0fvWqbuJSNZi8CVGWgn6/3vM07
         8gHF7Ta9zP82bXtvOEJbSmJ7DqBEupmmcMaorE8TZju2Nz4wkA27e9xh7q+i7Qkyq51h
         idMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263294; x=1797868094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ea23v8UanG61UqL6WMKJuxkQ4u2pll7fwRVHxFhsQUA=;
        b=NE7r/UCNbbZQynw4dhHlkaM+UzBT3rqkdSRnmWYYdlg+a4KuQhDDRNjc+5P0014nd+
         hJEg5MJrhTwTNagSCeaIqfyFbDMwZ+2VGQfMxwdM5NHmi+zEwKM7f9FbLq6zenK/ImpF
         YN9hEo+1GZw0s6cnMgQvtouz2qjsyN3INgu5KHZ1RgX3IURETYUNc51tDFN0f5eMYmck
         uAiq51i0lsU5CJ2VmVNG10ComBBEphyH2O8zxu8KHdcPSUokMfPvT/mlbn9G4TEzp7h6
         rRzsiOzla38XPhgJ5IUaJnA1TPg9nD3eO6xVPd2ru2ozaTohn+FJOi8dfHQ22q7oBR0w
         /aNA==
X-Gm-Message-State: AB4q+uEJIGvq+9LmY9uwBu3+rE7zIGrHB4vSlPBrjQku0azoKn3BiMhh
	zsXJlmCGd0xnUhlKt3KWom81YYKZMcXBu/k6K+VOB0ZnI0h0ceJSj5UiFJGj9cNd
X-Gm-Gg: AZFdTZdo7agzTB4eZWWVEXSzFudlyMswanDp1by96Wc/EQo9jFE6V8p6KekExqvvOVE
	VvD1h1Pl/gRFP4HOXYLttsZ6HtpiwbVJ4ZldrgqA0OXuX9ZBamz03G3Jl5aZoAMnwq2JNeI0/iO
	nKtkzMIMmN93YLNbvDse1Tj+9hTHXB2os+7StUudDCi/GqWFoSYDxvnYXrDKitn6cbSlX6ujy8H
	3jvrcBkoQCa8qju19eXZ0DWWinlQ4fI2HzhuxtEoNk5VdDDKDIiMM23dz+FpXoUXjCCjlDVYq0o
	MvWorTgeKKk/qllo+LcVe3CYnP6TJJYIrig3FGu0Haad8n3HcdfkidUtTSKxses+S3fuM3a/3S2
	uj/Hcgt13HCwWZ1Rm8h2rSnJcO5g1bT7eIOqaPoiQGz4/mco87FEXVYz2iWEfmEPijM7i0Z2Y7i
	t2v4BJNXIUfV1yAt4oPxuJc0nuZI31/CU0qAXRhC3dPTa9ovxyvvle4XIHvpHp/gb+PqyvIh3mf
	Lt4M9CaY/lllgWqR9UtK7sjoYjomI2vi6euvDF3Q/2+dNfLAdGv8qMNP4FLVObqkNw+TuVyOe4Z
	3O6owSK04/FO6CjGnZoSJaEe5JuhUXJ6wOcJ7r/QW2zCJBLESAj9XAFJfA+J8F0lSWwBGMI7kYl
	g8rGj8KgTKJnrSVHO56nn2Hl0Jff/JyEmyDoHZx2rCVJ2JaGodaT4riI=
X-Received: by 2002:a05:6102:3594:b0:7c3:8150:83e7 with SMTP id ada2fe7eead31-7db8df1d6c6mr3196504137.9.1797263294246;
        Mon, 14 Dec 2026 07:48:14 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db91b47281sm1404575137.11.2026.12.14.07.48.13
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:48:13 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v11 1/3] Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry Scan
Date: Mon, 14 Dec 2026 10:48:02 -0500
Message-ID: <20261214154804.910407-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214154804.910407-1-luiz.dentz@gmail.com>
References: <20261214154804.910407-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

discov_off() queues set_discoverable_sync() with no pending command,
which since the commit below fails the mgmt_pending_listed() check and
returns -ECANCELED. HCI_DISCOVERABLE is cleared and New Settings is
emitted, but Write Scan Enable is never sent, so the controller keeps
Inquiry Scan enabled and remains discoverable once the timeout expires.

Queue a dedicated callback which updates the discoverable state without
depending on a pending command.

Fixes: 302a1f674c00 ("Bluetooth: MGMT: Fix possible UAFs")
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 net/bluetooth/mgmt.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 24bab42e28ef..51dea11b269f 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -1058,7 +1058,10 @@ static void rpa_expired(struct work_struct *work)
 	hci_cmd_sync_queue(hdev, rpa_expired_sync, NULL, NULL);
 }
 
-static int set_discoverable_sync(struct hci_dev *hdev, void *data);
+static int discov_off_sync(struct hci_dev *hdev, void *data)
+{
+	return hci_update_discoverable_sync(hdev);
+}
 
 static void discov_off(struct work_struct *work)
 {
@@ -1078,7 +1081,7 @@ static void discov_off(struct work_struct *work)
 	hci_dev_clear_flag(hdev, HCI_DISCOVERABLE);
 	hdev->discov_timeout = 0;
 
-	hci_cmd_sync_queue(hdev, set_discoverable_sync, NULL, NULL);
+	hci_cmd_sync_queue(hdev, discov_off_sync, NULL, NULL);
 
 	mgmt_new_settings(hdev);
 
-- 
2.56.1

