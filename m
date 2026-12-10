Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921415;
	b=TGpqKORFMrZF7WZJ3YK9hUmU0piiO9MWxEQGcefejR6yzIeQlRyInvgGGJkTi2CdtOwE
	 dR++4ZBVGHAyxwM3A+U6GDlk1BYJTYYKDfp6jy4QawEoWAsvUaMcj7JyyEcvv90uajbVb
	 P4W7EvpbuIHlQltGCqrW352pxCjCq4JyAureMMALWNHbOx+EsOv+ufvJ2JvudyIEYedQE
	 lWeQl5GE6HJz/M5Gj+a30Arz1nJqnY9p7NusunkJyvHh+f7XEVFjbZ3oj6WAEvpoPlluc
	 1Q46xYKHqNDuaOWwwdWx3ZuPKCwu44Wx7XcJu+8b94j2BLkVq03NC5k+aSUibqUWaLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ea23v8UanG61UqL6WMKJuxkQ4u2pll7fwRVHxFhsQUA=;
	b=Mf2YW15xcvGbeOC0cmoeLnwP0oW7omejA+Te+C8YejnoaDt7yyIwVMuTyH1iuYb0VZi8
	 CTFabYW2GBQsyuhW+EM6oQgoRv6hX49LoRhPDusymm8+jWOK4pJPAE7xH2XUnOwKeDoE+
	 hvpJNiNjrI9bAbcDDUpQgxlbvNr8T2jThIPA+viQBePo57vZok8KPGscoM4P/2RCKWO5b
	 lUpJvK8l93IhhRlnP5TOaoL+1GINN4qouFSnPXA99qjckg+LwzVMuPRTcIt25WF+yvHq8
	 SZiDQfxg0gE517Ff+BgMCzDTQtIx7WsrqI4C/DNbEPeN86m7iVVQretqxKYWw2WzXAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BtTPEw1v;
	arc=none smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F54606A330
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68F54606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BtTPEw1v
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5f04cf66b67so674040e0c.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921414; x=1797526214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ea23v8UanG61UqL6WMKJuxkQ4u2pll7fwRVHxFhsQUA=;
        b=BtTPEw1v9se/aqhIpd6vEHT2ClwwArZzxx5nZxi7IH24Fvy8wa13cLhh9kcqCsa/gZ
         Jv2A2S0qaB8S3yLCxMdvNWl7dsud6szD4CnJPFBpWKll6gIrmi3CJMZ8MjjYqWRAAtgP
         VeqwYSz7RA7Xuu7BpPKytjgupTYFl3ii+I0Tgr2AXGfCZfG1IjCW/yYBMUu2zaSAw3I5
         64OSgjyXk+naLRwppkVjY4Flnqg4aW39LT17YiL6pzJznNntE8S0SYtR8Qtp0/dh05PW
         wrDfy3T+SxvvcpMe7oQWvD+Pd7fJjIxHlU9MJf/2o5A7+XponvGSpLWSmIsDuYWeSd11
         J56w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921414; x=1797526214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ea23v8UanG61UqL6WMKJuxkQ4u2pll7fwRVHxFhsQUA=;
        b=XIouqtiPNC/13itjzudc54Lww+/j7UBgz8qNppbwVala7GJI6+96FXkLdDyh8OUNpV
         1m/aZ5EzqLzecQEkYDGGcXBGhUJlqs9dI+qg3bgXNdJDH25FN7jYU/PgOPugoX606eb1
         +y7cchmplXES1RnwuQy8THMh+U/aeOTg7/Ce66Dtc+AKxF/TWMNcl6d0IRHDwDsffB2U
         rXCxmTWYP/mvkoXZDQACqx1sYsfU0xV1PKU66+bda4QQqyCvZxprOHJWAevM9pkGMbwj
         h+0cRIlwPi1uPWdaHgSpr+fzupqsky1pZTD9RSQzqZRDAwTc8kvfNfNLR5nsoe4ftu+O
         tbFw==
X-Gm-Message-State: AB4q+uEPr/B2rcJ9ScKB1i3Je30u+1J4JSU1L9Nt1uR4pn7k3KmPsx3n
	SzCnWPKjsFO0F/iDFSo3g+U56lhHsjlogWLxp3fuwjNxPzy2iix9YcrAuPhYQ38X
X-Gm-Gg: AZFdTZdT6jCLaAMGKREBCitRA2s7gru0dbSy6O9SFkw5u9BYxpN00/kMBgmHesJ7+NC
	ahJtkeIu+/aoiLf2dvHAIqA8f8BHwdJ2rqkQZy8+SHajX7Sm5GMaJG5rB1DZ8JZFMvxtfD6kxSe
	yjM00TZASceTa9OBkDXytkoHVymezsYd9wNPH3UMAxy/frHHU9Omixriyy7nATGMU0G6sJzCkOU
	Vvgm5uEFBBBe97baAncbqvdrYlQYoP3aLdewLMLwRQXCpg21xRIfwT5OeYIO7myOnkXl9a+w970
	qCFrPLRUzlsBdTvGFeDqcweuQ8W7YUFCbMqtYJ6vvZdAIMfbjb9LDdqLmKQiz0f7cxfWH037O8L
	lOBWq3bzXEqNm/q5wVaDzHKi0PkGiCcIrGrTVQ3EBdwQ7sPjy5d8+5EDCgj/ABWx/BIMJbVOs52
	2EPTYLsJEQIkgW4nOJYQG14qwYxyocnlSTPjwfp8A6zBETnXZj8YkkP8aL3rY53AbFDslcSi2zO
	Biwi2a3bjgYgf2UKgDr9I29xw11Q0XW+dl4vPKhTUGYhMLKGAEpT06prqgkfkkXv+Z0cVHyXFd6
	A7qg5yq+AoVKxUEAB7QzfJG5ftxRKz373BLsWxP6/r5CJEeWlW3CNPTo6SSO0tDdTCaMjdDk13L
	ifgB85WYVgTO9HMHu98EnLSOiVczhlcndiiUvxnZSobyx6pu80qd9cBwom6rzlgXwQ7l1ymhqY+
	QlzQ==
X-Received: by 2002:a05:6122:1d42:b0:5f0:4f22:b3e7 with SMTP id 71dfb90a1353d-5f05331d43bmr3549327e0c.10.1796921414188;
        Thu, 10 Dec 2026 08:50:14 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f05306e933sm2179761e0c.11.2026.12.10.08.50.13
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:13 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v3 1/3] Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry Scan
Date: Thu, 10 Dec 2026 11:50:04 -0500
Message-ID: <20261210165006.3579332-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210165006.3579332-1-luiz.dentz@gmail.com>
References: <20261210165006.3579332-1-luiz.dentz@gmail.com>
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

