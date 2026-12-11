Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005787;
	b=qm0ZYSHzorM/C9xDbUAP/jR0bt0EEWRrkn4UjdHmbyTA4Xde987DOqfA8v8lGn3iWHwS
	 GUVTS/9+CDwPo7RGK/iDP8yVJ094VQR7RFGQV8REFcNOtwrv5MDjuzxHQAugvJWonC1K+
	 DbLUQd83r9ZkwLFVrkQrEXr0K443AW2DYVqJSwNKUbmqfHlcL1TG/RmtYpllG/aHFl9G+
	 SQFP6nu2YjQRfqKJG0gvz1g7HZ6cyzySDyTYnxEoOP+1fiDfclkieW1NmPpE1m4K3c/+N
	 5hr3xNIKaFuRTFsU7g7RrOnE1X+fVcMtCQYBG5em6Aaw5DS3id0CabxooHzXW0T7qvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ea23v8UanG61UqL6WMKJuxkQ4u2pll7fwRVHxFhsQUA=;
	b=u3+4/PGBppIlbAMN+LmiebdXAmhyMl/ScsQjJBOkeCrAf/z99BmMNTjDaiD9Iz+UjS+K
	 VgEPndkUTKY9Gp2SbpfnmAFPhWJO8yMWmWvVbXTUH70pyO06fhsxmN6DutwUE7Fp+iY+o
	 geqi3H1YvqR80XUqxY9e5yTezjXrsK1Kst2W4n1AKL6RD9xMn2LepQtFMf6F96ouHnqG6
	 Zwg5WlURXuQ+z52fJYWyce/2diu4owWfAOUIjbsUa/4PbQ3wE5TAF/6wwAx2RVJcVPtvI
	 7e2ZsqgNtM4n2XP3infWE2HFq8cC+gwRIxwg4Nd+B/HMmEm9XaIDuI6Pqt/SI2xfXjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bFobrt/E";
	arc=none smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22EE3606A327
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:16:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22EE3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFobrt/E
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-990a39ba4fbso273935241.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:16:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005786; x=1797610586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ea23v8UanG61UqL6WMKJuxkQ4u2pll7fwRVHxFhsQUA=;
        b=bFobrt/EYO3Ph6F9AfJ294rJghIgi7zSQIgUpGqG7wOz0LNKs0ptFd59UVw7eHcJd4
         we+hszFxtieZnJYhB3m23aU+0O0txAhy2Rv1j5UvkJjynMxqh9NYiNn3uc5Wl6sWqsE5
         oW2A2MKgupIwiwFdQJTkQYVieVJlimhgj+3T9VE9CVXowIzEje3/vvnkLH+Ye/SIC98f
         /dPJRUggjhzQfV3fTe1LMs6Wqd6vK1zWDVWvO9/eMULRj414fPEnbkHXLjKzA4qzrzTL
         ArSp6NowVvqFmD/C4NdQKqJEfueIj+yn5Hflzw7ke/WUIvN+Y9K9FIs0rC/jmQxbodeH
         nSTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005786; x=1797610586;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ea23v8UanG61UqL6WMKJuxkQ4u2pll7fwRVHxFhsQUA=;
        b=FzQHmIZ4shI/8QgcSCLVtVYkSoU6RIZFEGqC8YoRfd3Rrisv81wsOy2/Be83WBcg05
         kPumL/HVetmHya4e6GFVtXEKZ9Vv/CBueSO6L9D9alV9REXhbjd7QOyYwYJHlguSummv
         qayRkc3KS4sxEk+MHdRYk380FAk+rp/7z0VtDEECi9E9Cp2VDFA9iKA3YmUoWpXC/h5I
         TwtEYEvivudE+3sTz9wOEI00o5pCdamonIvTj//dCkJszcRffDjlBG/MJJKJwmJomC94
         ywjQ6FRxEDBxOT0Edh9Tmc2ufMz//cK/m5rrsRl8q74u1c2CBkWqpZxR7UXiM2rigJDw
         FAOQ==
X-Gm-Message-State: AB4q+uHSZsK/82i78ZQfheCfDTkWUkiMJ2qVZC0qR9YlLRVXzqxN6Yzj
	qIUx+RWn1y/zncZNlR3wTn2hUUo0doCv5XXHv7+edjP4XOULGFoSVfy066l0IDkd
X-Gm-Gg: AZFdTZeIcVATRY97rSa6v33f46xy49G+jYVIcvtwJBNZdj/a8j7FTyuAFodJwymzQsB
	S6KJNISCfLm0LlABU5UyYG4ZWYRaGNrFGNXp4XDI5aYaMF5x61GWzrHrKfK+hnQozEu2moGmyIp
	n8zQ8qD5wWrXr1gcjSAhmuSg6G6P7FI2aZixuQQnaTcJc3odQ8LOb/UX3n3DZNr4iXyAs5k7iqI
	e2sTB97YmSa7WgCg8v4wIylK7kPTOwqxKeHQ+FZVrH82Pz5Ov+PyCXCgLrLrpxMPA/5HFfR6J4i
	en6K14guDJcWhlzECori8Xi6/zGv0n8brpwR+O8wmHBvro6SQ4v0ivaJpMEm1cQiuYRZLGSViMo
	oPMZCzAEkQ7a00+k1iK6ExLIObW84KZEV+a3IIfSRDrhI13yaWLUV8mc75PPc+OTLd6e12TKbJ1
	sBTj6GgVng0NoLKKMhsrUy4Ke1P+I3g7s/WVF8rrajXb4QBC61zMkYPQdjnFFYSg3qX3Ve9yVpA
	nw3xIx10rBeHU1MFwX3Q0TuS67SR4CgHDvPq8o3giCxVeIQzsDmwgyZ4ofIWlEfO04HJ/cTta4C
	JrIFu3zx83wroboE3oualpDV4as3L5gWxLC90qeZGdvC++xBMJLzhnmECmuTWxeAr1XsKPYL6An
	nug/9lmWCH+9sG+TEJ/g0SVjrQ11HjDRfqnhG8U9+Ze2nN1149BI4GSs=
X-Received: by 2002:a05:6102:e12:b0:7c3:8150:83e7 with SMTP id ada2fe7eead31-7db731004demr2388824137.9.1797005785949;
        Fri, 11 Dec 2026 08:16:25 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72a4f2f7sm1162267137.2.2026.12.11.08.16.25
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:16:25 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v7 1/3] Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry Scan
Date: Fri, 11 Dec 2026 11:16:13 -0500
Message-ID: <20261211161615.4124096-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211161615.4124096-1-luiz.dentz@gmail.com>
References: <20261211161615.4124096-1-luiz.dentz@gmail.com>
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

