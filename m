Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269618;
	b=LLW4oQsJnGGZFy+jeXJ97FCmo4XJgMk5nQumgGazcaIlbJdODbODDIO2lc/x0Wt39yWJ
	 91GrVc0Ks0uNpQJ3dopaI6a0a0zk8t5LNqQE5FnDwR1Cr75/RIWLCbUxm9HlA8SnV6mqg
	 GE1BSbV+cM17RKD5gurN89a3mrvoQkMDbBHXCaDyQtfIddD9JSHJROrCOhdBnGrggMrWX
	 u/WIWtoFxQw+MtijOoFu4TycI32uFO5UKVdLp+dtLwPXQQ4qowMXg1kPEyv4SdVjcEsMU
	 2QVhiCiZAFkc1Eu3Qg7CuuSvt+hAuq8LvLu1hwcs7T3TInBp+Nz2eOax3mLaItwcUJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K1i8DPQmfVNQlUdJG1QvLiddAIDVWiKdeV1nLkdHN/Q=;
	b=1JGhTvHtpVi262hZrK561HGTz898syTp9b6KDlQQt1bBg4QjFSa24mLy23rOC4bz8Hwn
	 Adhk7D4GVv8InIBb+2fXEc8OPDNhr8851UUHLpRdkcMgDf5Tl+c/54yw0pdCxNrCiXUzD
	 fnSIUPOIBcSYQzzABm6ilAmIYDXkRnfkh8+i8Qqv1gMPw32icRGM0Uy7BkhjgJzd30ytM
	 zplyqaKbyCYuzV8E7PMlffFSxP2+SibzIn8lPOI265gpIss9akyDrV0rSQtfZ0w05osjn
	 DyMSLVj9SOpXco/WG7b2nCwYuQgp05Ec8KHcNpnOF79uJYvDWEWNphwUr1RiDtZSoSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ru+NNpW8;
	arc=none smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E055D606A331
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E055D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ru+NNpW8
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7db1ef651e3so2144439137.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269617; x=1797874417; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=K1i8DPQmfVNQlUdJG1QvLiddAIDVWiKdeV1nLkdHN/Q=;
        b=Ru+NNpW8oPprUZR1LNIYDB6vVIuiP5eba70JZt2/LK2baXHoQVtgxDC9g1TpzHf+It
         CkFiYQK6WsMn+frJwXl+1S6A+AI/jxVw6VzEmarLSdctBsfLThqtVDvjAC5Jj5Ul/BTS
         PDAOmt0EDICwcQ7QRxt+N5Q7rug/ohB+oRN73y8JQoOpVCLHn4qbf2yCDj6yZuUhfUr1
         TGxOt4LFsWHKTMQCnawccnb2UZSwTHvb9InCpnfFwwxXRITScs9DmHTULeEEXMw2SCdc
         V/0PEykRrF46J4eGseKfr4LC/cmOL86nga658mYn41mH411iTSms7LImdgdKMlS79leP
         vU+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269617; x=1797874417;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=K1i8DPQmfVNQlUdJG1QvLiddAIDVWiKdeV1nLkdHN/Q=;
        b=gVvWwJ/ob2m7Bq/M0tPqOO/dZdqigKScUmedotDRw1tM/ew9FXJfb7SbJo8nVzqzG3
         IMQk71quQf/JUFvdPArXBp/dOMhw+apNYQMQynFaMn5Ynu4MDN1l9SMvv/1HacXzWGow
         UPWXCNoyuNLb32r4ZE6NP0bidM3TUX0Pb1FQQ6Ky4x1tK3dZ5fGp7eullkmzRctxrAZz
         y4Be1k1sjexXBALnWlxAM3Hsv5Xv8xpdATegSXWTFCyMK/K9NsloJjXc3hcAPUyCAB2L
         RFabXUmkHEdGrf3YrY0q8bUb2yMEjhSX9yjCUSeO9dA6/ya+/rPE0Xx5GJlcrl2L8kWP
         owSg==
X-Gm-Message-State: AB4q+uHFiV07cmYdGLB36heXDLrnWiOQ30nSlP5bNRZlPptMijTrS8w3
	Li+Yvv2+8mVsFnpix3QyU/oX1IoKLELjRA8dRCioFfFlchDjoI5RNHO6XkgQDH+b
X-Gm-Gg: AZFdTZcVaoL+PO5F7BJtBsNt6OojLiQBEfjbSDV7H0JsQySGgMI044kYatRE6EcBiew
	sBFGv/b5oPWCiDbHiazgZx5azB/FOxClP9zCQ0fvtilaz0fS4FUjw4JT/glfGDCT8yB6Lygixwq
	jhtPOCgV1P+hl5ZBj53A7jxLXBUPWnE/JvcyjdRxDfUorhI9IcmiEK9awm5hQNIDBTF9SfzzWBj
	Y1t6DdkujBnptUQ4rX7Kvc34Hvc0YvVVE0Fx5OIAmqJxVGDM7gO/Lb7WZ1jeRJMPp/G+W+P6DQc
	2W7dlrxZeWd3TFPZAOnB6MJHpnnoVch1udDdcPd/uE9s7eD4aTRYLZlclICJrr/uXqwlElKVsAX
	XwbOY5mQ6x55n/oGX1gWHyiNz81j3xti8SBnHwO1uaikwAJXOUJsdRDCByqELB2pDj53ATMIYFs
	rEQdTyqBda0aOBf2X+KAGldfqbdKGJLZ8LH7XoUhzfHzLNu7yg2ELdGjgg5rGRACk4739M/Lhxo
	EORTph7G0sbTqMWjY8zWlbdRMj5AKrw3Z2Go3MvVTANRSoKi1w7YbMT71TcBZD3/ph+ynfexXC/
	GM43NJ0y5NaHDvlu/+YR8eNIW9a9G7s7vpI7GZT6ihRJ4rbCflp9xogZ4A6i+3evEvvbbydLEtd
	FDPknOWJFUeJwV25vBE5vrGjPJtOPeZTkQ4Y2zBaw1r+sO5e+oW1EQ38qqomnAw4rDi8zGWDV/G
	zw
X-Received: by 2002:a05:6102:2ad0:b0:7d5:c1e0:2482 with SMTP id ada2fe7eead31-7db8df36b63mr3888167137.11.1797269616817;
        Mon, 14 Dec 2026 09:33:36 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.36
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:36 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 38/39] test: functional: add controller mode test
Date: Mon, 14 Dec 2026 12:32:53 -0500
Message-ID: <20261214173255.1070867-39-luiz.dentz@gmail.com>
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

This adds test_gap_controller_mode, checking the controller reports the
settings of the BR/EDR, LE or dual mode bluetoothd is configured with,
the controller being powered on before bluetoothd starts.

Assisted-by: OpenCode:claude-opus-5.5
---
 test/functional/test_gap.py | 41 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/test/functional/test_gap.py b/test/functional/test_gap.py
index 24c5cddcfa43..e7e6a70a0fee 100644
--- a/test/functional/test_gap.py
+++ b/test/functional/test_gap.py
@@ -9,7 +9,13 @@ import time
 
 import pytest
 
-from pytest_bluezenv import Bluetoothd, Pexpect, find_exe, host_config
+from pytest_bluezenv import (
+    Bluetoothd,
+    Pexpect,
+    find_exe,
+    host_config,
+    parametrized_host_config,
+)
 from pytest_bluezenv.utils import bluez_src_dir
 
 pytestmark = [pytest.mark.vm]
@@ -358,3 +364,36 @@ def test_gap_rfcomm_power_cycle(hosts, paired_ctls):
     client.expect("Done")
 
     assert rfcomm_receive(server, frames * RFCOMM_FRAME) == frames * RFCOMM_FRAME
+
+
+# Controller modes, with the settings the controller is expected to report
+# and not to report once bluetoothd has configured it
+CONTROLLER_MODES = {
+    "dual": ({"br/edr", "le"}, set()),
+    "bredr": ({"br/edr"}, {"le"}),
+    "le": ({"le"}, {"br/edr"}),
+}
+
+controller_mode_config = parametrized_host_config(
+    [
+        ([Bluetoothd(conf=f"[General]\nControllerMode = {mode}\n"), Pexpect()],)
+        for mode in CONTROLLER_MODES
+    ],
+    ids=list(CONTROLLER_MODES),
+)
+
+
+@controller_mode_config
+def test_gap_controller_mode(hosts, request):
+    (host,) = hosts
+
+    mode = request.node.callspec.id.split("-")[0]
+    present, absent = CONTROLLER_MODES[mode]
+
+    ctl = spawn_bluetoothctl(host)
+    ctl.send("mgmt.info\n")
+    _, m = expect(ctl, r"current settings: ([^\r\n]*)\r?\n", timeout=REPLY_TIMEOUT)
+    settings = set(m[0].decode("utf-8").split())
+
+    assert present <= settings, settings
+    assert not absent & settings, settings
-- 
2.56.1

