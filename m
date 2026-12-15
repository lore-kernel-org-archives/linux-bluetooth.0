Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358545;
	b=BVbz1oMXmq5FRcoXRzK5tDEVbeFFQCKVHCwOvZ8vl6hwVQiB4dI3xmkz6Yn5Kv4WP+8n
	 kduVMPkIwNZvZeqhjD/mwJYLDigTxei0+nAq5X6Di2dQLIyFr1qIazWVLIMMNAst+f1w+
	 erjLpGgafTC45USNfdj9+QHpCMAT1Rpw03ZCYPvnMHH036+2y4Ut63A5FPcNS04/fea7T
	 e+d2qMe590vBrHmIkXrmqsPsINGU0qMU5zBYOnLsA729eUJP8/76i3oXYlDcquxg4JCd5
	 /hxHLfeq4pgUO7grxPd6qKFsZp+77wj9FLJwvC5NVRKVPWFUVIaoyhY+F4BLYfhGcPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tWclA9xkMh+dVrYuD4MWqATNVjVLgFfneRsA9oPR8O4=;
	b=xXCbasef1S8LP+kaaSod5hRxzq+9QncCn5DRjRM7pW6aDD0veyagLcvCWPAB8KVnsbPH
	 SIneGPC645KwmEuESyBbUtQZEqSp6Z0ABw/ki46jqQhMx9Jd6krCG4vyUhBiOKXlrgqqI
	 wGSAphQMaHmH8y5Yrl+REeMJDg5Jy2Nln53XGyeSZXf2LfKz2bQIcV5/wEptfuDdl41Sm
	 tOwWJmaTD2UERE6yzhAhqnuF55yN5zma7I5KHlH6WJgTBYzwGArBbzSBTx4111b5Dsu7U
	 y0/UoUZ1VVUMicGQXKgCkutu+rl/mur78E7AXsC6/RRc7o6VKeyV/ckx13XV2nf5SHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m7JIom2D;
	arc=none smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2889606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 18:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2889606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m7JIom2D
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f0253fb411so373152e0c.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 10:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358544; x=1797963344; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tWclA9xkMh+dVrYuD4MWqATNVjVLgFfneRsA9oPR8O4=;
        b=m7JIom2DejUiYHyQJs/kRoJJsM58QV8w90eAoqdEp9Qho3JTPAMOYXoWKuHDIiFLpL
         j6Ah/c4KYSyQcfMb6R1WarThDZyMQo9F8GGfLDUksJIgr8MFJXL1nTTRDWiAS9v0grqV
         dxR5RJSWe5Apqs8eLR/BRYKu61m+XGTJnqYIrxRCc8CO4U1dtKn43q+AMPq49IZDcXaI
         QVrhUHlLMn0GjlOs90cuBXE4W+B32f2Adq5TrqtrkC1ryP3Qfvj/k1zxZeFLgry93ohl
         XNnONjDBVf0//dB7WMbPN0Tu/e1RKbA25i9hTfz6brx2y9B+wo8LgbWrLbXbWXyJkBIf
         HdXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358544; x=1797963344;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tWclA9xkMh+dVrYuD4MWqATNVjVLgFfneRsA9oPR8O4=;
        b=nnqXS/KkLc6Lc3mPKj1dDovhqs4XbTxmvjHRr9WcLFYIzLMV2Ua3OyKDnQzlF/Q6DM
         VTFAKeY2tH89RZVDzK+Zx9qLXmfkMbhcae+T6dg4RB8d2t8UbD3OjP9yGaUO3H0HZIAT
         SWScrl1GRnn06SiVlZrg8eV828x2QaiqLM1QY9Q98/c5u2n3ybz3nGzvYj/5L1ctyGua
         eApazdwU2El0dN1JMAh55v4ZiCNkhva5/VKCM7IfqVL1BoFuemEuc0sEObpNHjJbBKsJ
         UXA0WlVZ8n0YhVUwT1YyGA8ySjwMg5ppOMkV5nf6DRmP7ZfGY0IoFU6eBGlWm1QPaRru
         iOhQ==
X-Gm-Message-State: AB4q+uFX8BzxyuNs0fiP1K3NTba5kW4oxh+APeBFLMoVdxNxYDI66pm/
	uZkLKz14Ow4MSBhe80YIA2kZleRdup1DT+wv0YdjV2CD0+5mrYRbru8xI2OQc3WK+FE=
X-Gm-Gg: AZFdTZceShZKbiP2wPw3VziJWiSMOY9ydiR8av8MgLGCMd8gkmNb5YGAGd7Gj1Hftgd
	kv38odLNwc2GiunBBY/CWmfG28t/6ibUIGejVdyHh6c8HoF74JAcnZC2vGXgN+bW+9RjfmKYTDE
	UnXR08O9a0p2HV+CAkLW5YgUsp3MDcRvr0lfALEn+ghfoDqMOe+5576bnA0kB13HbWUUA2+WkUz
	xYrOyautVy7SiPmQVVD7z+62oZ8qmIBEn4Wpb8VUnxzuwAmSJOIXJiqexeGHX7uv/C0CITxuPZM
	QEBlj9YuPbExowQQNAHn7PlxuYOzTMtfeIyVlAuAgxwIJ5X7PLBepsfSs0YZQeXJWH3hsYnyR3J
	/9BDXQDnCE70K1pc/Amj3YoXRh//U/J0dvcI6HIrJpu2q1lxAtktv8JGjMlaZGWJacoUFb/lLwZ
	+zihbWQ+YLAOeo1z8BSMyoliljsiwsMr6H036Xjw1bVSuJDvPAe6EERFocCWAEAGU4yL/bqHkdV
	T365S8xJfRKcmdDgkAAPRrS+A2dxCwoLiCc8oKYiWRMMa1KEo7/VHWsCMehDnbrcwrjfJ6k+fp3
	j2+JvJIE9uqUzHWozfpQdlL5Z/gT68DM2dW2l+vL42Q8cLkbU/4F21qcTbyDlzw8hv4UNnwTtlA
	iY+pmmchFR0OmN9Z8bIfd1ef4bTSX38olv6HgPH5vw7ux/KivGGIysMo=
X-Received: by 2002:a05:6122:2b8:b0:5f0:3d2c:8e13 with SMTP id 71dfb90a1353d-5f1ab69f243mr257652e0c.15.1797358543994;
        Tue, 15 Dec 2026 10:15:43 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1b357c2sm738982e0c.17.2026.12.15.10.15.42
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:15:43 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 06/13] test: functional: add HoG mouse test during BR/EDR inquiry
Date: Tue, 15 Dec 2026 13:15:18 -0500
Message-ID: <20261215181525.1730655-7-luiz.dentz@gmail.com>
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

Receive and compare mouse reports during inquiry and check that the
LE link is still up after inquiry stops.

Assisted-by: OpenCode:gpt-6.3-astra
---
 test/functional/test_hog.py | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/test/functional/test_hog.py b/test/functional/test_hog.py
index cb18abdf374f..2817d891a1d2 100644
--- a/test/functional/test_hog.py
+++ b/test/functional/test_hog.py
@@ -357,6 +357,38 @@ def test_hog_discovery(hosts):
     expect(ctl, r"\tConnected: yes", timeout=REPLY_TIMEOUT)
 
 
+@host_config(
+    [Bluetoothd(conf=HOG_CONF.replace("ControllerMode = le\n", "")), Pexpect()],
+    [Bluetoothd(conf=HOG_CONF), Pexpect()],
+    [Bluetoothd(conf="[General]\nControllerMode = bredr\n"), Pexpect()],
+)
+def test_hog_mouse_inquiry(hosts):
+    from .test_gap import discoverable, new_device, scan_off
+
+    host0, host1, host2 = hosts
+    ctl, mouse = hog_connect(host0, host1, "hog-mouse.bt")
+    discoverable(host2)
+
+    ctl.send("scan bredr\n")
+    expect_all(
+        ctl,
+        [
+            f"Controller {host0.bdaddr.upper()} Discovering: yes",
+            new_device(host2),
+        ],
+    )
+
+    for report in MOUSE_REPORTS:
+        notify(mouse, LOCAL_REPORT, report)
+        assert expect_notification(ctl) == report
+
+    ctl.send("show\n")
+    expect(ctl, r"\tDiscovering: yes", timeout=REPLY_TIMEOUT)
+    scan_off(host0, ctl)
+    ctl.send(f"info {host1.bdaddr.upper()}\n")
+    expect(ctl, r"\tConnected: yes", timeout=REPLY_TIMEOUT)
+
+
 # How long the HID device stays idle, with the link up and nothing to
 # report, e.g. a keyboard nobody types on
 IDLE_TIME = 10
-- 
2.56.1

