Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531648;
	b=MTXpGMjZwR9FjP8K/G7qVlJ5k/63zWz0WmXRwZ9A+kb0JDqKsiVgkmps7DawcXSqNjot
	 ohzPnxMcIxXzxJER8cndFSnUmqpzDWNEf2nltrz9X8Ygdf19tpefQaVwEJNJtMXM2uWFz
	 qkkgJgI1XkIadzi65cin+8VXSue7T5BLkFpwBRkT9ckWpRymkwxmfUrcVFJ5ncCWdQFdc
	 m90HomwGiaiXlheLElMAxzcdbftS7D93o2J1//2C4SnMXVvLfAXB42yLjVXtWh0iF7Iqk
	 wrchsJNKH4pByjwtWdZvPR1PffPnyip/P4mT9laXtAttEFwdAWUWyTp58iHWXYeAF/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nY6vg8d7aXsxYAykLxnhMtQ+zJ6emsSuvMkCe60/1Qw=;
	b=WcnD2uCQ/LpGKluG0yprjE6/4JGsGU6VUdZ1Tbx/fL91zAMnqGbzQlqEEnZzULh21kRR
	 rhX66ybQ0xONJ8qXrOxXMFMp5UcjvbmTkrVEn62W//VVRWxRzUDS3pHBRnz10nSHhwTdX
	 z5L19UEbZJWH/y901PW8bOK9tqCVyr3Rt2eNiqsXfg2rsO75wWAJaUMgY+SSy3A6+8lHn
	 11hCh12K2xIXeWupL+R6dKBSUIvV7gf0iXOhjAcMw2Tg4ox8y4YXhNYhvBXT77Id0QOks
	 QoZKorZ/4ANLoh+Bs00CJIDvWrOFsxzhR9gpNk2dsnBeo3X+wGf7V7agkm66jm0cU/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWAJmgdG;
	arc=none smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A57E1606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 18:20:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A57E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWAJmgdG
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-74ab99038afso734719137.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 10:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531647; x=1798136447; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nY6vg8d7aXsxYAykLxnhMtQ+zJ6emsSuvMkCe60/1Qw=;
        b=pWAJmgdGztkBYxFNNiUZZ/NsQCE0QaZFGpGraAaZd99kttZQ/AmjxV6sYk/Y+rXLcC
         eym7D4KRv45jZO0oPhqTUhC5d8MCNEzGHxwVVIeJvuZCB9YzR7COHmEqg+iwX15cilRc
         sYdKDrl6HuLaBH4MFCvDZcRpYXprepnRM6eTvnACquWdhy1thz7595rXSvAUjOFC26u8
         CYUID8CqrE4/hsQBnVpffiGHLr9g2x2db4yxrHr+Gj/CVwhx7+9c8pJKvPbV5fBjOjl9
         I8JeDe1Pn6ckzGFuFneoQN2dGvtKMPbPW/WWo9uo3czgsM7OaAfHCJyz1b8lmg/nZPkO
         1eXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531647; x=1798136447;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nY6vg8d7aXsxYAykLxnhMtQ+zJ6emsSuvMkCe60/1Qw=;
        b=PvgbZgbEAfbUsDRaf63407T65QPIHO2VIpUcNfOLksL4D9x3Jog6KeNXVrsOXR5cEJ
         MhWEjhNqbRIVQ65U7S6qCeiEX6U0aP+c50V+SSlwGOeFxkAEYGgxvL8Fllg+P5YJvpiI
         anSC9iQFJNy+Y2d2yD2DtJKGknnzrCeCjftAk5i/G6kuE/fbjs0Sc7uGDYtC/cIcPWIp
         m44yR5SVFH5l2LVoKnMsdqm4QX2gq5psjZ6Vb39YRt1uewNgPUnlK6m5dUksmY49bhb1
         ddBPfhUPwwMQpaFccT9m1DwG3OtIT8GUfTesaxjbIp0469c7mko/kBmffBqKHHl6ujd7
         CZ6w==
X-Gm-Message-State: AB4q+uECB1RhvJtR01qoxEgWmoUiLuQJw/SjB61w9oQz1qbcnhsgKMVG
	oyIXFN1DBpsVEn1mBJRpi8Kp93792k2CKAjRCUIlnGKF1x9MobTS3OcaEmTLtIjBBMw=
X-Gm-Gg: AZFdTZcTEV4PJk3cU692ggncO7IYVv3KM3tmvZWlPuOJT9V7x03a2S3a0Sf/LqaxSzo
	L7I+XWbDQbC+Z78er6WlZPs1YR4OWmLjylpf3HUVEoTMGxeqYLzhLkiwClPht3yddghOCkP7DDA
	+3d+BjDIW9uf39aDON31hEb6Jv7u5h50fDSZZOCMIWLE2YdCINAuQwvvprgSX+hCSR47gis2fyb
	giucD+UhjuR28H8oBbvm49/v/m2OvoHDq4B3MrcOtVbJs4YF8201G2a0UH0KBhbL4qpa0caybC1
	QBUdmu5ZGTbLfFRn9eEaGdv25poDwYZMUZisVVcCK+BLbaw9hL3h7picREKHW9P83O4fb7ywGTf
	AQZ1V3MkqeOkkC6T+LVtfA30yTI/76AYBbmaiF1Az604pGDxCVlhzb7u1VTefKk6Fr8PZqKQwnf
	nrxpkU1gBkhdaBQ9eWwyV4t88wqfB4gmdKFVeTcVq53l0Zvd7RszsYBqz62VboJEVNldJWouYoq
	yOpI9RSGafV/q7VYR1QXRO4M2BdRGpxSXBfDn37iU6mmv9SAoSM726MAuljZZhaUIxMhSrBi79q
	4dtCBLzWW1D/JIGI3IMRe7dTW9fndjK2DSpKArXB8GowI8v/vmfRm62Ylx7sUEvw7WxmupERmMe
	IufQkV3TWgIgtqDgHAFpeBUwCnz+RnSvoIloS5+VKhVGb+uESZxjAbGIe/F/E1u8IOwRjrKKoHj
	uyhQ==
X-Received: by 2002:a05:6102:5792:b0:7cc:2674:b78c with SMTP id ada2fe7eead31-7dd6c3386c9mr1425289137.7.1797531646743;
        Thu, 17 Dec 2026 10:20:46 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a16918b6sm2878295e0c.0.2026.12.17.10.20.46
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:20:46 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 07/10] test: functional: add AVRCP playback control during SBC streaming
Date: Thu, 17 Dec 2026 13:20:30 -0500
Message-ID: <20261217182033.965384-8-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217182033.965384-1-luiz.dentz@gmail.com>
References: <20261217182033.965384-1-luiz.dentz@gmail.com>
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

Drive play, pause and play from the sink. Check that the source
player receives each command and that the sink sees the new status
while the source holds the active transport.

Assisted-by: OpenCode:gpt-6.3-astra
---
 test/functional/test_a2dp.py | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/test/functional/test_a2dp.py b/test/functional/test_a2dp.py
index 16e11453359b..f76bd13fc259 100644
--- a/test/functional/test_a2dp.py
+++ b/test/functional/test_a2dp.py
@@ -25,6 +25,12 @@ from pytest_bluezenv import (
 )
 from pytest_bluezenv.utils import bluez_src_dir
 
+from .test_mpris_proxy import (
+    MPRIS_PLAYER_INTERFACE,
+    DummyMprisPlayer,
+    MprisProxy,
+)
+
 pytestmark = [pytest.mark.vm]
 
 A2DP_SOURCE_UUID = "0000110a-0000-1000-8000-00805f9b34fb"
@@ -460,6 +466,24 @@ def expect_active(source, transport):
     assert m[0] == b"active"
 
 
+@host_config(
+    [Bluetoothd(), Pexpect(), MprisProxy(), DummyMprisPlayer()],
+    [Bluetoothd(), Pexpect()],
+)
+def test_a2dp_avrcp_play_pause(a2dp_hosts):
+    host0, _, source, sink = a2dp_hosts
+    transport = acquire(source)
+    sink.expect(r"Player /org/bluez/\S+/player\d+")
+    play = ("Play", "Playing")
+    for method, status in (play, ("Pause", "Paused"), play):
+        sink.send(f"player.{method.lower()}\n")
+        sink.expect(f"{method} successful")
+        host0.dummy_player.expect(f"{MPRIS_PLAYER_INTERFACE}.{method}")
+        host0.dummy_player.set_status(status)
+        sink.expect(f"Status: {status.lower()}")
+        expect_active(source, transport)
+
+
 @host_config(
     [Bluetoothd(), Pexpect()],
     [Bluetoothd(), Pexpect()],
-- 
2.56.1

