Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436470;
	b=eFfbN4zUu6DJxE1sWXbLkrRD9wrn2+pYXwZUp97iTHygPh22c0IZYg+DqZ0vhXFY6trl
	 9mMwC+KYz/ddPllwu8P3RgQ64k2TmfjH35UPMXic0yXAQNdli4hneUjxQC+WRUM2MnajQ
	 OG0Sv11M0UBnIpH47SqR96K2rZp9jZa2FA5Ulu12B+BQlmFL8Rxd0eUMgQjSQif9eUJ+9
	 Dh/5vqsmnuIrFLIjSFPQq48Ts+vDAVOKunHR3AMaO4AL6897XFH1ebtx1FUbet63aEzev
	 FRrS5iBh0pNbELY9lWeGpiJk6Va2Sdj4TPY1VEYdI5WmTzh2GhchQWzBs30wwlsIEHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T7UHt9tFGrc9dn+NCVcB0M+hJdQEo0Qp/6lCLnwn3BM=;
	b=s9I2UuAJ+wFbSwSC9Pbioc/zu3Nrt6oX1ZD7T8oWkO6vNjM4etiqVn4PYks4qf0gCmE9
	 L6CDTct8Ot1mcisRLKTHe+0jfEBkNP2tXaeQxL8LnJtz9PRm1l3KoZ2mbv33MV5P16601
	 ZRbx/GvSBPqzhCoZCoNAw4/uXiQKaa8JaH3QMvhU+p+U+5w4FhWaN3bt9JL50GAqxXVO8
	 mtz58vCa6xJOi/ktDvL047s/VeHc0LQ1fghCIi6l4jfJydl5+iuZJ0cBpweiOeb/WNo9B
	 juThbHb3LXQDDMFe1mtz27iRHtthUedY9kSSECIGhI0BEjjOOYI+0SGm3LFvpGuGLPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BHWmzM8w;
	arc=none smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA08606A32C
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:54:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FA08606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BHWmzM8w
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-9a18039df77so404294241.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:54:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436469; x=1798041269; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=T7UHt9tFGrc9dn+NCVcB0M+hJdQEo0Qp/6lCLnwn3BM=;
        b=BHWmzM8wrKWVR+vSeVHYiO8yi288ZpvgWHe8+F9w2fkbiONDQvNFpM77TKKu8+vknT
         gyXEn6ghTDr8PP0397zO8nWZRsLwef9Tactlw8U9bJH05MIXd7AzrhfDNTgS8SRmXMqS
         zKOQelhOCbrZgbmrhN62h0LzX3NMuqknR3f2EdoYdWz0Fb4IGx/43QajI6D1wcScBxLM
         3O+Lt1wh+y2VHAZOHLiqeJS+PV0LmrxyWa0mTkk46KU5nudD4IngVquoJHO2zuKC2kZI
         P8mVW46WDciD82ZFMQ94MguJUOiQweEXtTyxuRRtm0JM1JxyZE4nz+mPn0xM2yzjyZ0p
         w8mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436469; x=1798041269;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=T7UHt9tFGrc9dn+NCVcB0M+hJdQEo0Qp/6lCLnwn3BM=;
        b=0dqdTxF7lHkEVq+sfVUW44yRBB2ziTJnkjiSGfUSH7c3RiLqELELEnK/5s+CcIc4Mg
         C3y6x2MpfCE1t8qsmMnJpQovPCmybl8w/Ez5lqMyE0JNFfHZHd+2uctnoskANl8niBsJ
         7nkVQ7vOtNnDIdElSZfTshP+Jvpxf79hX59CadzB35mJ1QyKG7OslQfE9G38dZfFJNkT
         JHHk+rmfOWTvyigsoWJf2r7R66sAWWf0ypuEHvIMsQeGfRr5M/9EdQAjEw/7Obj/LKxk
         etCOfCQPjW1OL2/HC3/pD/dC/BC/hJAIm1Z/bXJsBu0nx/EOlCCW0Wp6CVwFX+VMPc4u
         BbBw==
X-Gm-Message-State: AB4q+uGgr+4UTXE0VI+fRuw3IwikieArPkgo6YvNsFM6++R3vMirn6Y6
	TfbUDrk1fL2AOXddqDNY+ZiERj/TgKGvco92mpm8la9b9pdOlw7lT5QJNIlc7fjA
X-Gm-Gg: AZFdTZfFGSOPknTxhkq6lZr4xho3NP+oSj7Pu6Pj/KT1ntpJMvFSAnWNJ+tsruhH1KD
	vimx4ggtO0jVRk1yQWefzUTnNzPE4Qmc7LTVMdHQtIogyh6sZtLQu+agtGkd6o1kURbaUKlTQ5d
	wSsvheI6TaRATKWEU0EO2DPU3KY+lLfFShAt/F/U8FRcReMbw1IqUcx+D7X7w4xlRZ3ScORef7U
	FL10If3NLzB2fehF9h7gPOym0x+q28+YUwgqwd9PwUZaitALeI0NkDfgbJMAAS9prDDBn6tdTMq
	vQg1jRJaZ5h0kpchafhoGcydSYiPlMKH32HW880MpLNtSYRldhcu+Ezf6ggPCiwKcPVJ0iCKmyB
	k6JXZ/tuWooV3hN0HILep9DRdevXfczoHO5YbQRmBBfgEzQEMSKSz5L10GOWfVcPyJjXQywWday
	qkVPotANNKsepEvMonnky5DucOw7I47ETOJTAdebXDmBKAFkcJfBC24UelUVXtTpMGsG95Uh0VJ
	isP3GArIwzINgb1rWMvpK3sdtua5VWMwHfTmgywdCjK/3rQfZniiRNVuBM8xQ17GZ1Fh6OzaEAn
	4WHWGMjoR46PfK2PHk+0h1WVWgWElT7PMHICN0aawXPAJRof3UlkZ954bB+Si/+FK9Y14MGH7n2
	iZrN4gkXEwr52X/Rj8d0NFI8GHAiMZGdY4ngmIiJQ5LD+d7hf3yi/5eH6QbOjZW6jBtk7HqSxdJ
	mZ
X-Received: by 2002:a05:6102:1610:b0:7cf:61e8:c508 with SMTP id ada2fe7eead31-7dbd0337fcfmr1595995137.21.1797436469423;
        Wed, 16 Dec 2026 07:54:29 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc0790f56sm1768399137.5.2026.12.16.07.54.28
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:54:29 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 07/15] test: functional: add timed BR/EDR discovery test
Date: Wed, 16 Dec 2026 10:54:05 -0500
Message-ID: <20261216155413.91596-8-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216155413.91596-1-luiz.dentz@gmail.com>
References: <20261216155413.91596-1-luiz.dentz@gmail.com>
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

