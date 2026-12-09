Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849898;
	b=BPb3T7QMne8pfhg5ZUg8FNzpC5+ztqQrShqgm0Q7i5RHVBqrvpn4Y4bKkci+9an37wBQ
	 OKmCXLDUeVRfT56wdQG00aTsoXLpaN4Yvg7Gb+hKWkx80xozRDCqh7I8oRjz4ch3QiAk0
	 OkjSJHWwtG+z6MuzSyiVz8wAtOrq0ZAkpQDxR44Qb6kAuHg07d/9VFnHK2RwjJmB+yqCl
	 m4SdwcRBjpipzNgInEU3Cs4zdVTlzUgsg5iYsuC3bQtQomS1CXTG5qetv2ATZACeSaCnz
	 YZ/Yl1jWT9kLaDv0BfrN9mcEQOUondUXMHMGTHHnLAVh9W5c0vXaMf0idr4Av+I9yKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ea23v8UanG61UqL6WMKJuxkQ4u2pll7fwRVHxFhsQUA=;
	b=TtyZ4BhIY9tJTcOBpS8Efcpqb7L3FizEp/4cRocIp+ywzKrFu0UHnyMFWV8NLkzvpHT0
	 sCwoJFB/DZ/72e6nRkOv1oJj6TLpbMNIFjc63EsNBk0glM4KnI3obkrzjiZC+0L1mDsxx
	 B0BhHrdM8SXckLhRYGR3FWQudu3ZMZmUHAiQUrfMxBtAD63whjrZD+xV22IQZyD2yHeQy
	 eQ33xjE5nVGtNfuYY8c8cPvajOERMiJ8Z4sNsHzKac1xX6oMbarh2rlh62ml+R0kn+/6O
	 vXRF0f1VvtQ0pwRH2prv5HCOdl6VhPG6nGvaVBXxRIEVv9x6TzQC89vlDfGSJSct8Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oc+rpKFB;
	arc=none smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A12D8606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 20:58:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A12D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oc+rpKFB
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-9828fee1b4bso457643241.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 12:58:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849896; x=1797454696; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ea23v8UanG61UqL6WMKJuxkQ4u2pll7fwRVHxFhsQUA=;
        b=Oc+rpKFBKAzqs7TIVUNExI7aQ4p8MDw0Tjn4yPiSFPkcZeDBgnA1j2cEwHHit6nBI0
         iI2vhsq8v2C+3UMNGzoiWtb0OLJ4SK1eVdWwHOzG6SN04k//XHd39ILVx9cXXrFEYxqj
         DHMq5uT9rMpUoQqbwmaK9KuF2MKJAInVbVVTApPdlj69l5Z4Q1KNyRW4jrYwOesT/nQ5
         8k6+IYVhGvE0LLxdXkhrXBos2pgREHd0k3boBtgkHlxGFkJeCbAxiogVp9C6IUMl/tcp
         1uhXhBNFCRe+hG1CwrE6p463mRI1tedjPXvRp0rw0NreYwyOplqVq5ToRmjqmjn/JMbi
         Lc7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849896; x=1797454696;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ea23v8UanG61UqL6WMKJuxkQ4u2pll7fwRVHxFhsQUA=;
        b=CVtUoJubHum5tzUw2ORsbZEVcMECJexWce54+hKpM6/iW5zr35ZXJz4wp0Pfbd9Nlw
         JOUVPdwB3NXLw/3FmgOJY8ideEkLEMn2FRqEQFqftlqaVWToNqMmDZmS1TcJfe0cVT7n
         a4d2S3EvYGoC1hmulAfm46Us7AcN30Nvtv8Yx8mxlwHTG6OaA+BxuOxXpQyxl38mXHnW
         ffdqFcTTrRJRHFrTWbZUVgSk0RjYzOZcmvMQJ57E1Brno2y09PQVfhGiD6Sa9UwxmJuw
         l20nf2xy+h2QcWfAyeO3HK0943xUFJQgu9pLR3PQi8Ny8UhIrhu13UevyXewY7skexus
         sx7w==
X-Gm-Message-State: AB4q+uEJU2JJ6BJ2ZofA4JRfmYlEW0I6eUgvte0VmQanratzj5cffxzu
	zYitZ8uZBYc/Ct7uk6pCg+dK4mOGzTXbJXrJ4xU8ecQ16NnqU65c6EiKJOmFSQ==
X-Gm-Gg: AZFdTZc0C60qLn42Oknme/9hGj3lfUUf8cEZFG5bWAQuJeJUls/r4Ur+zg8BhjsKOFq
	OgpcKRwAunHdgkUx5ABi5PZgO5hwNsObHT4MmDDoafs0ZZz6eqhDzarXl8GHgsCnolY9V8KEWiO
	/UIRBSADHqNpI+/yh7CVoHxDU0GuDSob64eDzg9az9r/d7/ktXw5e5ibaydIrv6Y2YWUAz1Q8tV
	VnoPYoeEYOL7gfXI04u2nAqU/4dYG0hKDpdMzKCvqOU2LaoT6Asi/fKIy/ZMMm11viPMtHZYOUs
	uFtsK1dSyDST7Hna7686yU494VRrp6eN8/AgpKOT4UhSd+coj4ff1UFf8r+K1WiXyiQ1XIE2WAe
	PuLp3Sk21yZEwAZbMOZRcya011hrrjgQcoWISgrqzAcf3yPU+hGAHAMkCgGFxAMa/aE76J/ui/q
	MG24XcVVtqGzrVh0935mSfIHMi/V+URy25bGW9SqT6pqq0qvuM1F/iY+2HHPRus4xeN28STQPfp
	yAAVghPLWPa2+6wAVJ6hHeoTZG7TVWvWem2CdBOi+bCGSqTV1SmocsjTuU2lvsQP5ukyI/XSo31
	OMvkUf8wNRsDBXJ20prcZ+fJSNHi4P/sJRAlLY5Qca9VFa+YmvPN+Txa7N30LL0AaBl+oJqNwFC
	Ldn6kK9+u7YPU8xnHBOnbiZNtHziXfrEfoJ+RgrEbEAjT3cyLeLwwJMk=
X-Received: by 2002:a05:6102:6e85:b0:7db:1828:d62d with SMTP id ada2fe7eead31-7db48e685bdmr1604937137.9.1796849896424;
        Wed, 09 Dec 2026 12:58:16 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a11031848bsm1117620241.12.2026.12.09.12.58.15
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:58:16 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v2 1/3] Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry Scan
Date: Wed,  9 Dec 2026 15:58:03 -0500
Message-ID: <20261209205805.3324074-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209205805.3324074-1-luiz.dentz@gmail.com>
References: <20261209205805.3324074-1-luiz.dentz@gmail.com>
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

