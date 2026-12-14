Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269605;
	b=SM4LWHtt8cOX7TMR6XIBdBommp7H8nhC6cmv1xXFBgKH2t50qtMAQfMBYrjgfhCEzofj
	 IsYgPsME47Zt6j7CjYTCY3A8m2ZsE3Pw3n6kwKZXXUMtPVhVcy2A1ljWWFpfDH4oLOVEh
	 jtSrglvhTXexU0UNjkwR8fJTzR/ml9BpEk+o3fQ47fA0wyuADmAva36u/EK3ChS++WXki
	 f/XxCuykDi3DPZQ+Y+p18MM2cW8IekTipIqbhbbKD/IGLSqkMZuBvoqdQM/Z8FZU2pPfA
	 0QnaMcvT3QdcR6M+UOR2uPM2n/TcfStY/AE9WMzCFSbQcXApfGhoPszdEfa6ZF0mUrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NU7uL69VbcnL7RY+DDamXi7foTvM9hCXrp6tQj+TRoo=;
	b=n2TuZhiAM8Frc5X8qu4f72irk6zZaI4Iw6PaRxxA2jdK66wbfFRCBeCozEUgkL4Cx6pn
	 fJg9zjU4XnOit76F1G7wsHJ1ZiESfzFfMs6/9FsxgyYEO8dILepHfWnT+Lh+HvmLRq6BD
	 7b/efkrKxC0ukgBfLbjGjn1HKaBDixR9lpFUCauT3b9gO94nXkWHxMVnTp4GVdM+NzfW+
	 jezSypSbdvQuahXHFCNiR9qFgGj9PVDd+Hxa6piCvqoaQa5gHiIG4rPvtXF1eUQt/bbz1
	 2nRwwdabnECZZwBpTvUXERBhgyRmqKVHPsPEU+h7VwWCI/hpjBklrll9QHB2EdWUOHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kRs/vR2N";
	arc=none smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71266606A338
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71266606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRs/vR2N
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-990703f817fso2038567241.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269604; x=1797874404; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NU7uL69VbcnL7RY+DDamXi7foTvM9hCXrp6tQj+TRoo=;
        b=kRs/vR2NAlkidr4Hb7T38Tisa8/W+LtMTE3SpCNdWdaxQoeUi9CQD9UvTaK3GpEp0C
         a2s7d2l6jPhMGrs/WVoVjwMb7ft5+qqlSf83zc+rH0tUwIT/c7qrH9JJlxMwWZhj3Z9X
         LC06UIwETR7Ln+UqR5hlnhPa++N5nWsjvxsZLKOLRJBEURTFAsUuOTZvDy7YqIcfnUks
         HtfF0Jg1OWh+GHs0u4CkGXkOM0HNjolXiKdE2J2c8/fB2/tuL1h2WPU1gWIimYVF+lF0
         hML3SjZiNxWvS6Of5Huhf8w6hRKYuX9alDZ/GKTg2hP7z3u9Qf0WX2wpwY6ffbWR68/X
         7eqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269604; x=1797874404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NU7uL69VbcnL7RY+DDamXi7foTvM9hCXrp6tQj+TRoo=;
        b=XAWQPbBuhQ2yI5UtB9mVO9cbYDDbyGOSZxFJ1tqbqrGWtXHWEH6SGN9/Z+SiFbNwjD
         mR5MIGrDbx1/U1wT10jzvxoGWgh8+N7f7hip53wBeZt8gbcmUXrnbSAYVDPi88xJVpyR
         CGcK1PHf9dQEDJPeLi/VmqbXml/v4t62jgKmqlZrqk5G7Z3KbrR7swVFAVhSVMPq6vEQ
         7oYwdkHJ7BdeSimLqGlo/Jd5q14+ttcGRqzLXGQrIHWp4gP0TCUY28EzzqQndQL2txVe
         wOxjyyzsO7Mi7oHKpZ3vS2pcKyS9GQR22LX3uDXMgslZY32Vy+emqqkEloRTy9/iR5sP
         wdfw==
X-Gm-Message-State: AB4q+uFEnNBzo5PLcDt4vg6lbrDSUS+EaMBAI6A/egjq/WE4+l4GYxDy
	FUaC5fU0Gwxv4aOmRSx1eXCLZjQbMD8vgbA0miKfalfUsVgO4BO/WH40DTLIE7pq
X-Gm-Gg: AZFdTZcHijinaV+v4UsBPjzrV9mBq1HJeO78k4Fh8ybowDtVhY/ShjtQQ5kRNvZ+fLU
	XuV8G5YXsrLioIpiaYNxeHQ9gHPE6VLFH9hfz1JUcVQOAxsYkukOur7VdPSmEgc9CPNyurIEiPQ
	mqyT9izPzdikfIK+/ALFV5hN6LiPnVFIurwzMPDqAaLNxsASgPEUxkBrt0O9M1hutozC7LfuqCm
	kLzkmJ26od6smutge57Ri4xlkoUe1fYTDFqFY2AT+GYyd7+e5s1PSZq8nuryJhyjsLXgzxeEp3s
	Z/tQ0WDDxU8CUf+e/pu5P2jO0zgc61yLWjUyK/USgBbkn7mdhFac9WWmdLkwtE8rk00uRf8Pk7u
	WJqItROpZpkBufTPK+oPJ1PGhRBtrlyBLAqPcgvcY1UzWlBVYIjyQ1cVNMHPH8j8Hh8bMeaS0SV
	LGTkl8bMCvG+K24ycQLpDTUfL104hN9bhF83YkiUacPCM6E4VSWIrzhUTBPnRS7jhy0uq5okL73
	TBG/neB+1poS0UDVaSVDEnjudD+samM4kYqIgD38dOhW+jkvobZa7J7PAFINQymeJ/la+RHYAcz
	m86U1RzdMlbhp05NgcvEtnVcxRI7T7tUSYnfd/RCzU+I1BZ1gYPoKDeioEH7cKYFS7A1iv6dwj5
	3a4BjMiOXuBMIPRkxqhB8qwYfNZU5YGXFerdTaEZMwqZ6yxHQDH6xPv0=
X-Received: by 2002:a05:6102:3593:b0:7cc:26a8:e726 with SMTP id ada2fe7eead31-7db8e1906a5mr3658100137.26.1797269604145;
        Mon, 14 Dec 2026 09:33:24 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.23
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:23 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 23/39] test: functional: add A2DP with inquiry and HoG tests
Date: Mon, 14 Dec 2026 12:32:38 -0500
Message-ID: <20261214173255.1070867-24-luiz.dentz@gmail.com>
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

This adds test_a2dp_inquiry and test_a2dp_hog, checking an A2DP stream
stays active while the source inquires for a third host, and while it
pairs with and receives reports from a HoG keyboard over LE.

Assisted-by: OpenCode:claude-opus-5.5
---
 test/functional/test_a2dp.py | 112 +++++++++++++++++++++++++++++++++++
 1 file changed, 112 insertions(+)

diff --git a/test/functional/test_a2dp.py b/test/functional/test_a2dp.py
index ed51f79b8994..296428fdf3bb 100644
--- a/test/functional/test_a2dp.py
+++ b/test/functional/test_a2dp.py
@@ -433,3 +433,115 @@ def test_a2dp_open_collision(hosts):
     # transport channel, so the stream is aborted. The policy plugin then
     # connects again, without collision this time.
     wait_until(host1.avdtp_sink.opened)
+
+
+#
+# A2DP stream alongside discovery or a HoG device
+#
+
+
+def acquire(source):
+    """Acquire the transport of the source, returning it once active."""
+    _, m = source.expect(TRANSPORT_RE)
+    transport = m[0].decode("utf-8")
+
+    source.send(f"transport.acquire {transport}\n")
+    source.expect(r"Acquire successful: fd \d+ MTU \d+:\d+")
+    source.expect(f"Transport {transport} State: active")
+
+    return transport
+
+
+def expect_active(source, transport):
+    """The transport is still active."""
+    source.send(f"transport.show {transport}\n")
+    source.expect(f"Transport {transport}")
+    _, m = source.expect(r"\tState: (\w+)")
+    assert m[0] == b"active"
+
+
+@host_config(
+    [Bluetoothd(), Pexpect()],
+    [Bluetoothd(), Pexpect()],
+    [Bluetoothd(), Pexpect()],
+)
+def test_a2dp_inquiry(hosts):
+    host0, host1, host2 = hosts
+
+    source = start_bluetoothctl(host0, "a2dp-source-sbc.bt")
+    sink = start_bluetoothctl(host1, "a2dp-sink-sbc.bt")
+    pair(host0, source, host1, sink)
+
+    source.send(f"connect {host1.bdaddr}\n")
+    source.expect("Connection successful")
+    transport = acquire(source)
+
+    # While streaming, inquire for a third, discoverable host
+    other = host2.pexpect.spawn(
+        [
+            find_exe("client", "bluetoothctl"),
+            "--init-script",
+            script("gap-discoverable.bt"),
+        ]
+    )
+    other.expect(f"Controller {host2.bdaddr.upper()} Discoverable: yes")
+
+    source.send("scan bredr\n")
+    source.expect(f"Controller {host0.bdaddr.upper()} Discovering: yes")
+    source.expect(rf"NEW[^\r\n]*\] Device {host2.bdaddr.upper()}")
+    source.send("scan off\n")
+    source.expect(f"Controller {host0.bdaddr.upper()} Discovering: no")
+
+    expect_active(source, transport)
+
+
+@host_config(
+    [
+        Bluetoothd(conf="[GATT]\nExportClaimedServices = read-write\n"),
+        Pexpect(),
+    ],
+    [Bluetoothd(), Pexpect()],
+    [Bluetoothd(conf="[General]\nControllerMode = le\n"), Pexpect()],
+)
+def test_a2dp_hog(hosts):
+    from .test_hog import (
+        LOCAL_REPORT,
+        REPORTS,
+        enable_notifications,
+        expect_notification,
+        notify,
+    )
+    from .test_hog import pair_le as hog_pair_le
+    from .test_hog import spawn_bluetoothctl as hog_bluetoothctl
+
+    host0, host1, host2 = hosts
+
+    source = start_bluetoothctl(host0, "a2dp-source-sbc.bt")
+    sink = start_bluetoothctl(host1, "a2dp-sink-sbc.bt")
+    pair(host0, source, host1, sink)
+
+    source.send(f"connect {host1.bdaddr}\n")
+    source.expect("Connection successful")
+    transport = acquire(source)
+
+    # While streaming, pair with a HID device over LE and receive its
+    # reports. The source has no auto agent, so it is given one to pair
+    # Just Works.
+    source.send("agent off\n")
+    source.expect("Agent unregistered")
+    source.send("agent NoInputNoOutput\n")
+    source.expect("Agent registered")
+    source.send("default-agent\n")
+    source.expect("Default agent request successful")
+
+    device = hog_bluetoothctl(host2, "hog-device.bt")
+    device.expect("Application registered")
+    hog_pair_le(host0, source, host2, device)
+
+    enable_notifications(source, device, "2a4d", LOCAL_REPORT)
+
+    for report in REPORTS:
+        notify(device, LOCAL_REPORT, report)
+        assert expect_notification(source) == report
+
+    expect_active(source, transport)
-- 
2.56.1

