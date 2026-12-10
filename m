Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937141;
	b=qs8VuI6LRERE65y63wKa26m6DK/Uu7fcjCM4/Wz8YGg2ro2HI2KdmMfeLTrqrBv+S2za
	 YI6E7g8boaIXSsFQI/8DqytnnwfNj4QIaaZ4twZuuC+UeT6viGGpgn6GR5iia8gUIMpW2
	 iBbww5ErUVsl+dhquSZld9U0RBHi7gPoqHbt9/7XMa5F7ACkt01VCKgcX7TNfslXmJLU1
	 2ZZ01FL1XGiAlfG6cs1hy4k00QBbwmd+S8iDZm763rOhAftFievPjN+vvh9TqkmgAS8aV
	 qGF7JPdWiAgesnQKdbn7Wnothu+3mqeY59g+K60/3kz3RuhfPZw8dZRf1AgMTEfhTLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dMbHXBLhlpJJrDEIOL5cQG/qjFZwaUtOQiWeZKfXM08=;
	b=VR8i9wYCflQTLkymyfp56cXLNIvgO5q6Qbd6A9jcUDHktbUFd2QJHkookwRt+BVLyq0N
	 GtBqj+VUgmVJLPA7S0JPj7MIaFyl4f883rMQKc7eWvcJTTCg5S1Q4cmOtNUwO5Ji86iyn
	 34i0tSOnmnu4poXvYrXjmMQQ78Qb9YD9H8W+rlfG031vXOnAMVQR4W64vi2wbVgGil60f
	 bwZdMfDZ006qsO29qhaCup7vMN4j4dBTXbGSFGqrzZW7UdJYN56yb6LpwXmWSrUbewyZB
	 nq7zDCap1Crkjd//znc2NzR/NsIqaSk0RkvavURddLIIQrTduosnc/SkZXUfvNn5ImQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bu9zkGLT;
	arc=none smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56187606A329
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56187606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bu9zkGLT
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-9a0f2916d29so52036241.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937140; x=1797541940; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dMbHXBLhlpJJrDEIOL5cQG/qjFZwaUtOQiWeZKfXM08=;
        b=bu9zkGLThR9H65YAflo1NBH+DRQVUWGiJrBEXUVEbValhzDJtage44m98A6j6o6UfL
         D/XOX2nP5H+uBCKZNTKuu4Qpb9nBRHrUNj5PAG/4a3CLizAAaJxDlR09vB3KJQVXCkFW
         GDPHWAZVrfPgOgfuVPx9y8mzBACR3nFDWsCaUG/TywvolWVdcHGs3UQhOEgwaF9SDx7F
         bk8Tz/agluZqQPHKulptGsl0IQS4uWGjD/isNj9N4VGuyVPCh7/ifyHaNQa0ja7QIjGI
         jQPX/oucJbkpk4mH1AupkEcWiwsO2kyZDuN5s19BaXZYmyLUPvmsbAkIdvmUHeVLot6H
         YgCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937140; x=1797541940;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dMbHXBLhlpJJrDEIOL5cQG/qjFZwaUtOQiWeZKfXM08=;
        b=jco8Cpdiy6bCwAO7B6nqr1D629L4oshTXELWZLhMddt7eY8RG4sbuaqu5O5IAvYbIN
         TiCEexMlE6Y+6VcuS8CBteYdZRKaeFSbQ3/4E7Ve4elsru+sZQypX8LsXNFPNqmYdv+W
         71+posX3jz64emDUlhnDBRfkzYNMWsL/qDmiiRBNsi2M0xYmHaIDuG1aWQeldcmS7Sm/
         y7VSZtQcc90wZ5NKBM5dNObZZ/IUQJFafXN2NLHvOrZBlir7y4apzuqU5sNjoJLxM3fP
         euDwM2RmNDP8cBVHu7szZuhPvzjdSiJTFHE+jKlaEDXU5JHzfKZJ9vZjSAi4I8COJNkb
         jMEA==
X-Gm-Message-State: AB4q+uEiw6MerQ/0HcqLv3z8VKYkIpPej0oegWsj0+3Pz86P9uMQVW9u
	ffrLYEZGtG1rzDDphcTyoyTODX+40VSjqKBMs3x1boBY0I9dRuNy7IXwi3awmGbo
X-Gm-Gg: AZFdTZdiwGgQKnPgK1VoYFf0UC9aV3oU1nnjMkzJSASJUV2xfvlB9F2lUwZfwVL6N6H
	x1T5NB/feA3FSEffzmNfSZRFBtP/0a6OyxQsXx8LU9fWRRot8N3Hw7i9/sOwUsOL0r94FgSKHcW
	QrGTkSQsBqtChfakf/H2Wy+3OJOjRORf7euIjNEaTpRvWMm2dG+HcyEVSk0n6LK5+vZCHl0En6R
	CmGBe0x454WpVnjOmk50qIOnHletWFZfhZHRzKVV6kPM9FA8tFODb8cu4PuSVWAagW6DTZud7Qc
	E9GsMnkG7ZKUZUVyU6PGk2rr3Dn3lbIIffcbp2gDAP6PZLfn9sjgXTVp1EK6T+JZkYAvM0UaOYE
	bWIYfKYjZs6myFB4XcsK+ott6IzN/tRCE5tImT4uSsGDV4rWk/nlfZnHWq5bocTVQePJgOIAD8V
	ltnyIdAgdJUvOj7f06V5X8pnwgfU7MltjhKzEvHG/5+o+3ZcEImqcNmRZNo5SBaWsY30ruzC1MQ
	T4CP59V7zjaFS7MijD5byt2/jeswo2W0xMn8y2EOqkyWPQ2NjY4eB0TZ8A0AEga+rkSRU9t6+d/
	wC2uUTXCvBgGu3or5wiuGN1FnR1dcVS3MrFy7gXd23aK04MAUGwQxm/0oDE0nmzT4te6B/2eKFM
	lVi16B5C79D/CntmOVJFcHQtljB3NttYif5luVC7m884gV8NQbr/ij3y+620IW2jq0J8TdglA2d
	89
X-Received: by 2002:a05:6122:3a1a:b0:5e5:29f7:489 with SMTP id 71dfb90a1353d-5f0676ac3d4mr552453e0c.22.1796937140286;
        Thu, 10 Dec 2026 13:12:20 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.19
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:19 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 27/39] test: functional: add voice, mouse and power cycle unicast tests
Date: Thu, 10 Dec 2026 16:11:35 -0500
Message-ID: <20261210211148.3821870-28-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210211148.3821870-1-luiz.dentz@gmail.com>
References: <20261210211148.3821870-1-luiz.dentz@gmail.com>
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

This parametrizes test_bap_unicast_hog with a voice stream on a single
bidirectional CIS and a HoG mouse, and adds test_bap_unicast_power_cycle,
checking the initiator reconnects to the acceptor and the streams are
configured again once its adapter is powered off and on.

Assisted-by: OpenCode:claude-opus-5.5
---
 test/functional/test_bap.py | 71 ++++++++++++++++++++++++++++++++-----
 1 file changed, 63 insertions(+), 8 deletions(-)

diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index 66930689c1de..e0034d9155f0 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -1795,10 +1795,25 @@ concurrent_host_config = host_config(
 )
 
 
+# Streams run alongside the HID device: stereo music to an acceptor on
+# two CIS, or a voice call to a headset with a microphone on a single
+# bidirectional CIS
+UNICAST_STREAMS = {
+    "music": ("bap-source-lc3.bt", "bap-sink-lc3.bt", 2),
+    "voice": ("bap-duplex-lc3.bt", "bap-duplex-lc3.bt", 1),
+}
+
+# HID devices, with the reports each of them notifies
+HID_DEVICES = ["keyboard", "mouse"]
+
+
 @concurrent_host_config
-def test_bap_unicast_hog(hosts):
+@pytest.mark.parametrize("stream", list(UNICAST_STREAMS))
+@pytest.mark.parametrize("hid", HID_DEVICES)
+def test_bap_unicast_hog(hosts, stream, hid):
     from .test_hog import (
         LOCAL_REPORT,
+        MOUSE_REPORTS,
         REPORTS,
         enable_notifications,
         expect_notification,
@@ -1809,25 +1824,65 @@ def test_bap_unicast_hog(hosts):
 
     host0, host1, host2 = hosts
 
-    initiator = start_bluetoothctl(host0, "bap-source-lc3.bt")
-    acceptor = start_bluetoothctl(host1, "bap-sink-lc3.bt")
+    initiator_script, acceptor_script, cis = UNICAST_STREAMS[stream]
+    initiator = start_bluetoothctl(host0, initiator_script)
+    acceptor = start_bluetoothctl(host1, acceptor_script)
     pair_le(host0, initiator, host1, acceptor)
 
-    left, right = expect_transports(initiator, configured=True)
-    acquire_all(initiator, [left, right], cis=2)
+    transports = list(expect_transports(initiator, configured=True))
+    acquire_all(initiator, transports, cis=cis)
 
     # While streaming, discover and pair the HID device, then receive
     # its reports
-    device = hog_bluetoothctl(host2, "hog-device.bt")
+    if hid == "mouse":
+        device_script, reports = "hog-mouse.bt", MOUSE_REPORTS
+    else:
+        device_script, reports = "hog-device.bt", REPORTS
+
+    device = hog_bluetoothctl(host2, device_script)
     device.expect("Application registered", timeout=REPLY_TIMEOUT)
     hog_pair_le(host0, initiator, host2, device)
 
     enable_notifications(initiator, device, "2a4d", LOCAL_REPORT)
 
-    for report in REPORTS:
+    for report in reports:
         notify(device, LOCAL_REPORT, report)
         assert expect_notification(initiator) == report
 
     # The stream is not disturbed
-    for path in (left, right):
+    for path in transports:
         assert show_state(initiator, path) == "active"
+
+
+@unicast_host_config
+def test_bap_unicast_power_cycle(unicast_hosts):
+    host0, host1, initiator, acceptor = unicast_hosts
+
+    transports = list(expect_transports(initiator, configured=True))
+    acquire_all(initiator, transports, cis=2)
+
+    # Turning the initiator off drops the link and removes the streams
+    initiator.send("power off\n")
+    expect_all(
+        initiator,
+        [
+            f"Controller {host0.bdaddr.upper()} Powered: no",
+            r"DEL[^\r\n]*\] Transport /org/bluez/\S+/fd0",
+            r"DEL[^\r\n]*\] Transport /org/bluez/\S+/fd1",
+        ],
+    )
+    expect_all(acceptor, [f"Device {host0.bdaddr.upper()} Connected: no"])
+
+    # Once on again, the initiator reconnects to the acceptor it is bonded
+    # with as it advertises, and the streams are configured again
+    initiator.send("power on\n")
+    expect_all(
+        initiator,
+        [
+            f"Controller {host0.bdaddr.upper()} Powered: yes",
+            f"Device {host1.bdaddr.upper()} Connected: yes",
+        ],
+    )
+
+    transports = list(expect_transports(initiator, configured=True))
+    acquire_all(initiator, transports, cis=2)
-- 
2.56.1

