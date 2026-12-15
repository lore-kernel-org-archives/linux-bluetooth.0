Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358544;
	b=KCvgn4iBb9xmHpGdXezV7V6NoskROnbOWRWGBrxmWcNv00CsSgsGt4Mmv/H9CG08vyKf
	 dcu5UP57Vei/XrQ3CjBobmTMLjYMH05cMy9Qf3BX4IZZI8Omxgjh3DVc+uE6dC4F830jo
	 7cOznSmaGg1eyAcjcmYvv8KkN8/AYP/2rtssOUzJjsVC+0L5Cgq+C6yaDVIztFGeCcWEk
	 iQENPmNNjQcitXrzYGWkgSO8YsyWHUuntmGPKbpCHsvWAvsgTgPOR7qEXhl57H5BzjMhk
	 M3xAx5Aik/JZKV2CZ9DPInAO+y4aVGbvFIkmvM8O7TCmfsgI4l3DrGf0WkCOKBILj6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T7UHt9tFGrc9dn+NCVcB0M+hJdQEo0Qp/6lCLnwn3BM=;
	b=rHztuGH9K9kRTE5h8Vcs5Yc5zZ+nby20315HRtyTKjUUuVnr2st52JcsWHeV0pr6Xc9q
	 0BS6hwQxx8PTGmuaLNCMui2I/bwCIuPJBlCnE37T9f3AaErHK8Tcd/ItGDzGFcFhAocnH
	 MCyADTXocuLHpa7kk7dwo2aOWHIyYDPH5BUC3MkGkyv8wQxZXgnuuytdh4rVVHqMEBnKh
	 vzSWvqRKJ4Bf/AECwZy9O9uxkZ9oEzjtRKxSLHtsdZhBkslVFgX7rkQrslgUebVvv2m4u
	 bY41rZ0JZJAQukutayNqHV9F51esfo1WpUwUy+/I2GgJuYc6zt5G/hWfDUXqgo+k7pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=giGucNld;
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E43C606A321
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 18:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E43C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=giGucNld
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f031bfe1c6so619636e0c.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 10:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358543; x=1797963343; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=T7UHt9tFGrc9dn+NCVcB0M+hJdQEo0Qp/6lCLnwn3BM=;
        b=giGucNldCSd2mWJThMLOHPQTPu/q8h1gNUMMnqx82OxR+6W5t3a0zPNNgcb944TC0J
         58691O+rwTwX7SX1omOoUo+pfZ7k357UyI4wro/prhSfpdvIekY/zCyXibh2H/cVYYsz
         M3mZ4h/TyPa4CkGip0Ik4VfZivD/O/1whL1SGWhl9wO/tsQdCITtBBlHRZZIn3qhSaw9
         guBTAAGFQlZmHgf+eZQBad7eSGmTvbhuQSLg0mb89I4STFXFqUrjPHvl2TsLVATn9R8q
         jlrjQrfrojoBSGDN8aAUXtBhYQl5H58QJj9WZ25qkAQ+qZ5u2k7rm88pH//YiztJFKvI
         jQ3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358543; x=1797963343;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=T7UHt9tFGrc9dn+NCVcB0M+hJdQEo0Qp/6lCLnwn3BM=;
        b=W8VQ5f4UYcK7uFKMyyQ3tqvqJ6kLLXcZe+9AhsW6Yx1HPBeoC6eWbGIkhMl+DMpwX1
         KXgbE5xVn6lwcewZnOnoEt7/6GyRHEzlaC4SuxGgYliBJJnR/wFLrgO0UEttzC2MOHbT
         X0Uc3VwBfE6BuRE5a7+b8uiC4LrTp2mPdp8Cl2wtTZRPsRfIV6HxtH7LbRoJ+YsmtkCI
         XkKpSefqbaOvtwqad0vQr1BgqTTvqeZajrOvTQFawH3lh8AOSijSQmclbpjzqrG/OPT/
         7AKjjvnyorfDP682tIeZk5MmyyislwjsWfiNIKNr8Mu+RJxCMi4qCGrO09j9ONZPtTn/
         trTw==
X-Gm-Message-State: AB4q+uFEkUE6KjT05/HTSRXFNmfMKfe+AGHXRgJh6kZTIsILq5lakQYC
	Rc77cxizBlCeEUevTboDm1iCfTvdRkZNwTrthV7sjJMQ38Sau1bEPSd4fVEek993xiM=
X-Gm-Gg: AZFdTZeMLcKwEoqNGjvwpIccBHD+VjooalstIiifGavBWFUxbSwgSWMUwLuD1d3ebD6
	SzYyjNr4ThyOz0NKC46EW0Mj8K8eWlaCBFoL598sQUbBUHOM8fn11L8MOCj0IWeBJfTxEFNJYqD
	kQdUXHuGHea0bOgjPLNtbZ7+D09p1iOmuZzvp4+5uJ1kZ7goaJP2dwnL1viZL/+cf7TwKLCXd9q
	OT3l8YOzLTmQJwSLb2SRjejEROXeVPQV5aKx8bYJm8bR7N8Pxg7wzrEs0uo7NppZntmxPPLx75K
	1rFBJyf9/7+fyBqldEEGBp4jdfhPSJFdiX8HY1jqR0D/bOLeyymWwolYDsaoxKQuRGC/6fumq5n
	oD/rEP2bRVNriqR+39/oo4KN+SWG+evVBOOvT92n3yANle0HucYDCf0WUASwYaYJscGDHzHt6hS
	G8qeP1fJoQuXvNZobdFt2a3s4gyvPLesarVAmBNm61UI9NfjRSytwUAh0a4IArw33Gw5VOCpHcs
	02u79gHrinMNyA29pn6dgpw04IEl+9AyXB7hhTfGFZ6D0DcNl+FYyvBBJ0GXmzPBDnwW8boU4V6
	jrLDNLR9Hqs2XmWgQWPqxt4vQQ+TX91G4KNEjWjmKeejM3BBUYTTbwzfs31Ok8NqwI4IGDqhJ7A
	qGo4aRmlwcOk8uNUsEqT+7jCNtt5o9sI87ibFlQYYLBXDrfeipFNerxc=
X-Received: by 2002:a05:6122:4898:b0:5ca:856d:cf80 with SMTP id 71dfb90a1353d-5f1ab695d41mr478513e0c.11.1797358542644;
        Tue, 15 Dec 2026 10:15:42 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1b357c2sm738982e0c.17.2026.12.15.10.15.41
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:15:41 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 05/13] test: functional: add timed BR/EDR discovery test
Date: Tue, 15 Dec 2026 13:15:17 -0500
Message-ID: <20261215181525.1730655-6-luiz.dentz@gmail.com>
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

Check that a client finds a discoverable peer before its timeout and
that discovery stops when the client exits. Observe the session from
a second client so the test never needs to stop it explicitly.

Assisted-by: OpenCode:gpt-6.3-astra
---
 client/scripts/scan-observer.bt |  4 ++++
 test/functional/test_gap.py     | 24 ++++++++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 client/scripts/scan-observer.bt

diff --git a/client/scripts/scan-observer.bt b/client/scripts/scan-observer.bt
new file mode 100644
index 000000000000..56a831b29afa
--- /dev/null
+++ b/client/scripts/scan-observer.bt
@@ -0,0 +1,4 @@
+# Observe discovery started by a second client on the same controller:
+# bluetoothctl --timeout 5 scan bredr
+power on
+show
diff --git a/test/functional/test_gap.py b/test/functional/test_gap.py
index b0ec0d604114..c178c88ca921 100644
--- a/test/functional/test_gap.py
+++ b/test/functional/test_gap.py
@@ -236,6 +236,30 @@ def test_gap_discovery(hosts):
     assert info(ctl0, host1, ["Paired"]) == {"Paired": "no"}
 
 
+@gap_host_config
+def test_gap_timed_scan(hosts):
+    host0, host1 = hosts
+
+    peer = discoverable(host1)
+    observer = spawn_bluetoothctl(host0, "scan-observer.bt")
+    expect(observer, r"\tDiscovering: no", timeout=REPLY_TIMEOUT)
+
+    # The scanner exits on timeout. A separate client observes the end
+    # of discovery without issuing scan off itself.
+    start = time.monotonic()
+    scanner = host0.pexpect.spawn(
+        [find_exe("client", "bluetoothctl"), "--timeout", "5", "scan", "bredr"]
+    )
+    expect(observer, f"Controller {addr(host0)} Discovering: yes", timeout=5)
+    expect(scanner, new_device(host1), timeout=5)
+    expect(observer, f"Controller {addr(host0)} Discovering: no", timeout=10)
+    assert time.monotonic() - start >= 5, "Discovery stopped before timeout"
+
+    # The peer is still discoverable when the local session ends.
+    peer.send("show\n")
+    expect(peer, r"\tDiscoverable: yes", timeout=REPLY_TIMEOUT)
+
+
 @gap_host_config
 def test_gap_discoverable_power_cycle(hosts):
     host0, host1 = hosts
-- 
2.56.1

