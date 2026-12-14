Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269614;
	b=3M1j/RP61NXWLqY1laxXZeO1kEcwBsPuPuCGkLtK4+MpUYTdbVTc3xMMO6kH6efMt5gl
	 GC08SuEs174aa4OgVzCk1fcx/B0yagmt+AiBy4dA3q6LAvEVaL2P4kSr4fKuHWzFlO/yE
	 7E5+3+VR7mdIB8DpDnl4lxfy2/xdiMruTWRyeqP2nEW1CW6ojaV9kkpmzXopAqAVovOnJ
	 4aC3II7WJJEjOEPHLZiP2op9+/BREQl68x7M/6K97swipR2Jug4gZzPZNzZdYziCvu2kX
	 +cQ5V61MhaaQD2YsWUfv7+HwdsXxLLEALbIGgwtBoj49xis5mMgE1ZW7zI2Apt5iJ6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S19N5A3U1E+v4Sm94y8ezVfAn6O0fWF6HVlIGo/cTXY=;
	b=QglnXg+E3nzSM9PZgWh19SAxiRAaLlWOIZAB7mQMCAweuXn8c+tubH+K9EouvV1lk4W4
	 KIAZa6VRNFkKHDCi7A/LB4Ij1Vi5S/HJMAEhRUHxliXcqDdsGB87BEorD2voys9bxPJDp
	 7bXEcpe7gYWyF2EiMBmJs8mhJkS9eNI3nDyrnNw5w0zcDi7dc4YzYHDi8vr4qUoRedjDX
	 AtFhYtmPLxQlz7PI594Yhxbq3tHnXfGez/EZtsaKhESolFiAdhgLdKxLJy6h0SqqfT/uv
	 I6+AkoIwfHGLEMKo5TvM6Gwk0eBJr+pP1KR5KelIcuMAnLNddzw9exNH07mw7S48z9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QGuzk0SS;
	arc=none smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F0B606A33C
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48F0B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QGuzk0SS
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-9906a5410f5so249011241.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269613; x=1797874413; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S19N5A3U1E+v4Sm94y8ezVfAn6O0fWF6HVlIGo/cTXY=;
        b=QGuzk0SS5RwI9UoTg4aoLJP0WFYVhUBTBsEbMpRm2IQx4pYYoehts+WePV0Su+dTuf
         XFsZpyXQd8esjS+XMx+FC43UBsYoZnuVU6SLZluoerComa8EuM0n53vzy3bnpVzP8YUs
         zIlEY8/ln+mODCWk1SxlKOoVaKYT6hXArEo2ZtxjNRQwraVw7VlRoMnCPYUFZwvVWTHW
         kf647z9iCAMke0mSGu+PCSXRWsUnIk/B6SnXJhDf92eHaiGMfyzzWRvcCdJcaz3BpXGy
         i8yH2oTTA3ijTEdYVjMl7mvG40XS1mZD2hkHAoRvmfzDde47FeE+GFhgXLfxlqyVPZ2M
         CJVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269613; x=1797874413;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=S19N5A3U1E+v4Sm94y8ezVfAn6O0fWF6HVlIGo/cTXY=;
        b=g1DyzjBtoS+xO8By4UkeLv51De9mabNvXkajNDeYE7ZIjFRQ5ozoumOZ2JhjgcPt8g
         TzQ9AbK0WzXDbsGR24IV4AZ/JSIPBXqf2RYaS8g18mNOOGUmzL4vv/LPw2DFvE/eIkam
         1LsDO+Kb6SNKSEGE+ivFANoQNpghuCBpu4LGJ9WGFi7XeCTCqltzXu/zXlAo4dKFTc5K
         a73aosbDvT7OLvQvYNeBW0rBR40OxIq/g4O5g/8S05fTuH55tgMyPPNr7q+ymjI6xYwt
         mf6skEJE1lbBF6GK149OGFpLemoL9fcEfVmqiehi4k7Hg/21O0feVHidv27Q2BF5MQrl
         ZVqw==
X-Gm-Message-State: AB4q+uEDbQTYtF1+4Og2S3SpZAS3VIPE2EeoGgy0yFK0EhoJttkktCC1
	KWDA80zQu7pksHECT+uozsDyn9pj20BZsmBBjul/j9nkB4BeEUh1XrlOo9waGB4Y
X-Gm-Gg: AZFdTZcCzrwjC0F088qEPk3YHpwsWWiSGXU5z7eATTlIvpF209WtOY1ji5go5cxAccv
	nRCrFbs8RCPhsjsYDTDe8MqwY4NICT3Y04bkR0PsWA58kVQBN4wShTY51HklGghhDSbGC7uCxJa
	wck9vIkienod9H3SRpaIYi/uUSXLG/eh/ibfoV2k56arXrm4V9BUKmnR8L77Ar7Mkx2bIDN/UzT
	fKrnVtqPn/ZsDh6PE8R4hZ1IZu/MNN9PFhpZM3cUdBScjrY2Stg+EqfLZ0JsIoCWwDHQuhDHBFC
	x/s8qEC+lSqWkufaxtDHV/dmx1e0UoFp1d7/qjSDWj/GNHYzPa347x8qpy9JUBBKldQVmqivFAw
	OTG10K/5iE1+DKZeJhT+LLvWvdP/nSXCDIW7pNdoYDf8iRgX5SJbyt/8OiMh3OKVHFYnLE+m1fh
	U9WERxWzkHeHcvTK79BToeSJF4tyY4812L0BvTPLsLQXywDUpDMKysYy4lSBO3bjFlCrtEIbsqb
	vcNNZztFc89k05x2GULeCdLbJfs6ELjENmeorwLVGee8BM4d8vFdqtTGjs0IwzwGG/q3J+X316x
	ewvnGkjwFYqqWenHH64m+KFxt0eyhdN4nKe6bx171zdTXDcA8kfVLTs7QhhiWh3o1JbmRfgZpAt
	eDFeCHuR+V4I9i2JFhy2letvhTK1hr8vPW2qeY7x4FFa96U4nF0J+yuI=
X-Received: by 2002:a05:6102:50a6:b0:7db:4bdc:fd19 with SMTP id ada2fe7eead31-7dbb7db9e0cmr299579137.5.1797269613178;
        Mon, 14 Dec 2026 09:33:33 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.32
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:32 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 34/39] test: functional: add broadcast restart test
Date: Mon, 14 Dec 2026 12:32:49 -0500
Message-ID: <20261214173255.1070867-35-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214173255.1070867-1-luiz.dentz@gmail.com>
References: <20261214173255.1070867-1-luiz.dentz@gmail.com>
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

This adds test_bap_broadcast_restart, restarting bluetoothd of the
broadcast source and checking the sink loses the BIG and synchronizes
again once broadcasting resumes.

Assisted-by: OpenCode:claude-opus-5.5
---
 test/functional/test_bap.py | 66 +++++++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index f16e4dacfc6e..bb5eb1835c0a 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -1888,3 +1888,69 @@ def test_bap_unicast_power_cycle(unicast_hosts):
 
     transports = list(expect_transports(initiator, configured=True))
     acquire_all(initiator, transports, cis=2)
+
+
+def broadcast_restart(hosts, restart_bluetoothd, source_script, num_bis):
+    """
+    Each sink syncs to the first BIS of the broadcast, then the stack of
+    the source restarts and the sinks sync to the broadcast again.
+    """
+    source_host, *sink_hosts = hosts
+
+    def sync(sink):
+        """Sync to the first BIS only, returning all the transports."""
+        transports = []
+        for bis in range(1, num_bis + 1):
+            _, m = sink.expect(CONFIGURED + BIS_TRANSPORT.format(bis))
+            transports.append(m[0].decode("utf-8"))
+
+        sink.send(f"transport.select {transports[0]}\n")
+        sink.expect(r"Enter bcode\[value/no\]:")
+        sink.send(f"{BCAST_CODE}\n")
+        expect_all(sink, [ACQUIRED, f"Transport {transports[0]} State: active"])
+
+        return transports
+
+    source = start_bluetoothctl(source_host, source_script)
+    source.expect(ACQUIRED)
+    sinks = [start_bluetoothctl(host, "broadcast-sink.bt") for host in sink_hosts]
+    transports = [sync(sink) for sink in sinks]
+
+    # Restart the stack of the source: the broadcast stops, so every sink
+    # loses the BIG and its transports go away, including those that were
+    # not selected
+    restart_bluetoothd(source_host)
+    for sink, paths in zip(sinks, transports):
+        expect_all(sink, [rf"DEL[^\r\n]*\] Transport {t}" for t in paths])
+
+    # The endpoint of bluetoothctl is gone with the daemon, so it is
+    # started again to broadcast, and the sinks, still scanning, sync to it
+    source.close()
+    source = start_bluetoothctl(source_host, source_script)
+    source.expect(ACQUIRED)
+
+    for sink in sinks:
+        sync(sink)
+
+
+@host_config(
+    [Bluetoothd(conf=BAP_CONF), Pexpect()],
+    [Bluetoothd(conf=BAP_CONF), Pexpect()],
+)
+@pytest.mark.parametrize(
+    "source_script, num_bis",
+    [("broadcast-source.bt", 1), ("broadcast-source-ac13.bt", 2)],
+    ids=["1bis", "2bis-select-1"],
+)
+def test_bap_broadcast_restart(hosts, restart_bluetoothd, source_script, num_bis):
+    broadcast_restart(hosts, restart_bluetoothd, source_script, num_bis)
+
+
+@host_config(
+    [Bluetoothd(conf=BAP_CONF), Pexpect()],
+    [Bluetoothd(conf=BAP_CONF), Pexpect()],
+    [Bluetoothd(conf=BAP_CONF), Pexpect()],
+)
+def test_bap_broadcast_restart_two_sinks(hosts, restart_bluetoothd):
+    """Two sinks synchronized to the same BIS both lose it."""
+    broadcast_restart(hosts, restart_bluetoothd, "broadcast-source.bt", 1)
-- 
2.56.1

