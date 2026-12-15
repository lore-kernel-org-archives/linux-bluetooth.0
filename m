Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358548;
	b=Si1EiKy1y54fi+vgXA88kDFTHq/AbEpVi0u71bXdU0w1ZaKVFAjYykNcvi+AMiJl+D4Z
	 W/B1INidbrI5Ii37iGYnPNrUE9CQFp6cpy7+0oHWnTj0MPZqKeDkhOE8tzDjaOPGKer1m
	 JF0HHM/NRmy8ySJm2pzCZDaVM5czfM3+HMqw/D8NCRl29okZVRnIrOJqJiRI6CMJP866l
	 lIlYr4zJwafcwpzdZ6PmwvHbTsNsKy9wKOb+hfjw4IOdctus8SSTbd+nC1dWUXXXJRH4y
	 GZy5sf0oj48nqTI/JedARegQPB+4hzmE84w1iClT6/vvz8sMHUzZDa8gped1VMK2VbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZZnEx85GA9rzy0Cjf7w94TDOV1k/CgvFGXrAwwv1A4g=;
	b=4O58OyT4J14x6eossDllGKWW6waaAH7aKP4wOsz7+LhDRKuFyTtGCzUsRsQriXnXncVo
	 RFLxdyQrMhH1oOI2N9/IRfqaOYqfiPFw50lblZLUAOUPOcDAfRfuzl1N5OEYAF1tjzfGV
	 UAbtYCViI1F7nYMZYh5ffDOcRY6ysf8RDRwD9j1VvqHM8ryeJANkpbc6kRwZqbhJ3Mriz
	 DuIT5LRmnuyBZpJ6bkKsDFAEiRp4o2IgjDOyP3mgJoSYXAyaXhm97X0ItU4hHMGcdIYqH
	 1IsEI1x90ne51V6o4C/lVt7ZZnEyUwIqf1DyS83lL4oDHJRkCyHAgPD9PJq/anKKIOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qSh4kJmI;
	arc=none smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB04606A327
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 18:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BB04606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qSh4kJmI
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f0253fb411so373169e0c.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 10:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358547; x=1797963347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZZnEx85GA9rzy0Cjf7w94TDOV1k/CgvFGXrAwwv1A4g=;
        b=qSh4kJmI5FTQcLMJZo5I1tNlKep6D0A2dBnx94bgPxJZPhMqCYTXbEO/yGILwyviDN
         U/T4WUuRjgOXOk4Juom48ZcetB0tibP6jkc0WcNqQEZIGlaTavCzHQ0e5Ln/ZnmLWLg3
         IglNHJsrGuwu0pMgGpVyjDNOL8DffKfCsev1nAbxcFSm8KJiIMBT4LeFq08LIthWq1iY
         7fDxmaE4RDd7tJLrgyAZkt4MfEIb9r5ordjXTy/PgjfdQn0gE/QZZt+xshYS5KM0u7QA
         cf0SzPgr/DNbgb6rl+2lmfnZ5qbe6jqd320XxIUXcjAuRbx4R28VE7cShOjjem7VTdMN
         75mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358547; x=1797963347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZZnEx85GA9rzy0Cjf7w94TDOV1k/CgvFGXrAwwv1A4g=;
        b=w1I5rlmmX9RZfsvayFVT0k/vU95gpg+Us/279gI4RAE1bCuQ2PV8JS7Nz14nnDHs9I
         7M9gWl7YOdmvNhKqSNQdDCEVt6iM8v5tllKtTbirMMRhSapckgB2x61W5HfrXdOkhzKT
         PYDzFRxQAw27DnUxkRRMOxkODYvjGCn7wME3A1nIz/D15pOUiaKXywS2zl+IVl7BjYXG
         ifqnKUK8uZMNkNP9zCbQGDGEC2GyrbcDtORmyZfwaDP/xDle3bjAHkXRSMIvDC0QxiWZ
         yS2lQl/HYolNzTwclPIz9Rl8P4q/bc21aLHJca4C0DyenLgjUwYiPlZETaem90H2g+bG
         t9UA==
X-Gm-Message-State: AB4q+uHGb1OsT4+I2Gs0Ik2dVse07MCDEuZzDLZNvdZst9M/vT+gPRjD
	WxFVME23KzUHKaWeAlZRVOmFHK6Y9XzWLEyFvDj4nSKlNK8IVTDmhzgbPajEG2t8v3g=
X-Gm-Gg: AZFdTZefAPcegSJIw4MhVHk4ghCxD1fSUQKVuZJ9Ek9b5oeDYDxkNMpRsm1oCiDGVUK
	AJ68strQYSBnAR+A2gDPF/EveJ0MwMRI7RMcGFs1dKfdg3/R3060qhzuBkxifh+Rs/5EOPT/cgP
	VOpkkCetWLlFpnBUYiPcFLgnXEVLny6U5WiaR43WbCNcwljR9GDij9ftV2lgcaYnwmkrXl3cBSR
	79jUq914TyRSma4qYYJ72rvnvHmKOEZduSYOZAB6RjAZyw2eN7PLoJMKcEZVKQWYywHbkHNxrx4
	S1MpT8mnEpmuG8Kn9L32d47hbpGVwTbLrbFPOEOEZ1S9GdIFiSgXoE6opOCJ2Ko0hzH6pbylGh6
	/5csiJN7VpSkfnqBx+CljNhGYv0cJJbs/QTkx9qNLXYU4NZv1jcuNBuevSIZI9sgvkVTu9ZYqzu
	PVmI4w5qKpR3+mIbv7GNS+PHZzDbsYbKSCfjFDndTt6x+zfgyyE+T3W7qcJy1bH0eor7Gluz2iz
	GbzH+5q9+JoXhgcAfdMF+AxIA8FZ+fyyv+D9JjBKFNTxFYWy47TfrXrBxzjhZ7/f6GaPu1618GD
	2dfebmlNdhMARtTZyeAstAWtsZKk3FdxSjTTV39kCHWjo4zwM/l5vyFEfg3UOdAw5ewClakejBS
	3A1DrbvQRr9hwtviOsSAHtvhX2IGAklKwVCtnwQWe368pZq1jzt5Dikc=
X-Received: by 2002:a05:6122:4a11:20b0:5f0:424b:dbef with SMTP id 71dfb90a1353d-5f1ab57a36dmr251054e0c.8.1797358547015;
        Tue, 15 Dec 2026 10:15:47 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1b357c2sm738982e0c.17.2026.12.15.10.15.45
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:15:46 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 09/13] test: functional: add disconnection of both BAP set members
Date: Tue, 15 Dec 2026 13:15:21 -0500
Message-ID: <20261215181525.1730655-10-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215181525.1730655-1-luiz.dentz@gmail.com>
References: <20261215181525.1730655-1-luiz.dentz@gmail.com>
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

Stop each member advertising before it disconnects so the initiator
cannot reconnect to the first while the second disconnects. Check that
both transports disappear and both bonds remain.

Assisted-by: OpenCode:gpt-6.3-astra
---
 test/functional/test_bap.py | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index 28d73439177e..0b87c429dbf1 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -1707,6 +1707,28 @@ def test_bap_unicast_set_disconnect(set_hosts):
     info(initiator, host2, [rf"\tSets.Key: /org/bluez/hci0/{SET_PATH}"])
 
 
+@set_host_config
+def test_bap_unicast_set_disconnect_both(set_hosts):
+    host0, host1, host2, initiator, left, right, transports = set_hosts
+
+    for member, host in ((left, host1), (right, host2)):
+        # Stop advertising so the bonded initiator cannot reconnect.
+        member.send("advertise off\n")
+        expect_all(member, ["Advertising object unregistered"])
+        member.send(f"disconnect {host0.bdaddr.upper()}\n")
+        expect_all(
+            initiator,
+            [
+                f"Device {host.bdaddr.upper()} Connected: no",
+                r"DEL[^\r\n]*\] " + TRANSPORT.format(dev_addr(host)),
+            ],
+        )
+
+    assert list_transports(initiator, (host1, host2)) == [None, None]
+    for host in (host1, host2):
+        info(initiator, host, [r"\tConnected: no", r"\tBonded: yes"])
+
+
 def discover_set(source_host, source, left_host, right_host):
     """
     Scan until both members of the set have been found.
-- 
2.56.1

