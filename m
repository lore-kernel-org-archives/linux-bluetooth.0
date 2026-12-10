Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937150;
	b=pE9cNYem2o60iIHj9GBp5Ph2hiUumHvwwET5ileNNHNZlugW2snnqjfd08Kv3herZCdV
	 dw2EvLI3SI7B8urly2FrEAD08kIgxqWQar4DwV8ldTpSBsZGhMGec9kAtLh4cJmnRt7Mu
	 MU2UtnW7qhTwoI34SWXG/O2NUGGLHC0X6G8KciqpskDRamrmEE6eI9dLHTk/bWbWntRVh
	 60ir1kmMwGwhsRZmT95Wv4xfo7tTWZQo04u1N8iqMn1v5IugFJD+S/tFt9uLlcsX70k5l
	 p+xOidyZKt/Iao4A6E0wbOTpF3xcJofZWmNNMCk7SuZXE/ePkVZRTuu56vApCGRclNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TUz3MOVOeXlCdj3Spfg8qnXxwXWNf9+DQSXY4AFgE7c=;
	b=kgseu1ZWWILoDVBvvgPDTK2gOk4O2g/cO+gX4pn/2DP6DXlM2uLf2a/MprZ2iGG/364y
	 VHyE0Ksuszb/kGQj5rzmvC6salnXlN2zAT6ZfoyRDaZAbqnxI8XbcISopJmMxO6toJn+6
	 0hHfXRTPWeqeAKleIDtsKsBsFxHLd0UDc4Vd9RB9ZhLWS2NJ1K833f4HKXd9kP8NNo0C9
	 tk5TcO65tIxxJgqAX5ijZR9gFXVQjQHz2l0YWHjd9b6MvN++8xiGG7hpeUkMYzUK4Kc++
	 5lVEOIPDOEHK0Eib7j/dXDpbZbYuWORXuAcMfiBAAbGAL1DRq5pDV8pKDZSIe5kTLfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A9YmOqBQ;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D8B606A327
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41D8B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A9YmOqBQ
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f0462fc534so126279e0c.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937149; x=1797541949; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TUz3MOVOeXlCdj3Spfg8qnXxwXWNf9+DQSXY4AFgE7c=;
        b=A9YmOqBQiC1Yr1MZEQ4Lo8BEjVbgAh8ThHyRB7/Yoyzgjll37DuMqTqkrxZ25xYAEy
         zFCUI+ghg8OkgTQLlLuE00Na7CmyiGFHWQyK+cyjqRFp2v9D5jqtpd1t6M80Fc2i1aet
         oV7VS/ETM8LrfypJbzl+OHizITSqKFnv4JyQzsq4JFvqSFI12riqJTsknlAsKQqFweeU
         +nPxv8v9r4gq6PywbxtUrFWsT0GMWiSQsOA21Gvum9w2RTZI1pKQnVOQwZhQwHo0ItnJ
         QsakUgkaEU6uiV+iBoiF842+ptGDxbKlKbR6KHBgC/8utaHGPUNh4mqVrNp4mO40Lauq
         8rHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937149; x=1797541949;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=TUz3MOVOeXlCdj3Spfg8qnXxwXWNf9+DQSXY4AFgE7c=;
        b=u3+GUd2CMRF0c4TwJpV/SxiUEbpmzTHGKVLo2S0UkDcQDoHnWhf9xUw9HH6Z4KX8v8
         cecNoDwuComU1fYPb83D0rN83Ens1jKn6ggbGuxPUyDXZkgbkcyXikT3MzJuF8dfA/p7
         o8OGURnXvn72Byt3hGg8XPa7WjAg1aYmmpnFoCt+jqVKLfS1ajP3CnwX3jrUiVSPmKz4
         3huAy5Qps+BxHvORq4qc0/yL3LSzi0HYxx/iQM3PX3ef2opwf4RU8E7xHKK0pNzYdKmp
         qImLV35supYPpdRoplj6MeYmpD3zffGMb9o08fIPrOkHTNhzJR1BtGv84iBfPE1FVnwH
         pN1w==
X-Gm-Message-State: AB4q+uGiWMmzj3Tqk6YKJCsaYPXOUdB4fLfjK5uAm3Jsgb1dr22mGFsO
	tAMbe/ZuPu1fIVcjwd+7tPIVtdMQ8tFj83RWbIoNpEx5cn6bgKZDO35HCMIjpNJf
X-Gm-Gg: AZFdTZc94/RiM46vYnc63bARmdztCBb9/fHPx1e9edk3DATpRi3Jmu0M4ybS7jTTPyo
	t31csgljczvYVwE5//5rBqRSNXPDyFpxbCcjBowtvArekzXlvcjR4D5ilWG5OsSscC2km4bSO0C
	4U2WhB8cn4Qaug0BB7vCleZwM5wnNGBO3o/kBhE0oRSm8KcSmMHZgvEQhkVlvRflE+LjjVNHbjf
	LnVlQVAqeohcRv/1yIkMnyAH4JHVP0KPjXR2rb4IU+1cD/YkjwQeNQBgwnF2bvoJYwqWP2xl2Fc
	nPzBYFxevk/5cd+Rpigl/Z05kruVmrU4sRtTGMkk2JBwwC/Er0QkCtzO53OWFr4yLhSrAww5GMn
	929g94O/lTpYbwYC9jcK0VbG0IhpDvZX5koR5iUeVFxXJuypw/oWw5CaoJNPdo2pPlWKLTRO4Dy
	Doe2/Oxyq0auOjQVjYNxYFEqQ3mM5xmRvwctEYZwEDCPrbgNyBr+tdeO7muEr293qG6LgAitiBf
	AxTGZHPi3AGEhoCULQb6FxS1ZqVGpnMgip1ZAcriPqEjVqUlDGf4buuMT9E5QYedeveLLgGuXEg
	m27bOhOYCjRVnl/KHDmamKnupF/NNtXZ6aa9Q+A87V+i5z+3x2EyVTpn41fC/0LBr1h5zbQ/XKP
	+xQsXEssO4GI11N/PpBjFzFNy44liQUuQltNbavlUGgVk/lGIkq8LnLQ=
X-Received: by 2002:a05:6122:d1d:b0:5f0:424d:6a72 with SMTP id 71dfb90a1353d-5f0676861eamr695235e0c.21.1796937149152;
        Thu, 10 Dec 2026 13:12:29 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.28
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:28 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 38/39] test: functional: add controller mode test
Date: Thu, 10 Dec 2026 16:11:46 -0500
Message-ID: <20261210211148.3821870-39-luiz.dentz@gmail.com>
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

This adds test_gap_controller_mode, checking the controller reports the
settings of the BR/EDR, LE or dual mode bluetoothd is configured with,
the controller being powered on before bluetoothd starts.

Assisted-by: OpenCode:claude-opus-5.5
---
 test/functional/test_gap.py | 41 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/test/functional/test_gap.py b/test/functional/test_gap.py
index 24c5cddcfa43..b56ddf0442e1 100644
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
+    _, m = expect(ctl, r"current settings: ([^\r\n]*)", timeout=REPLY_TIMEOUT)
+    settings = set(m[0].decode("utf-8").split())
+
+    assert present <= settings, settings
+    assert not absent & settings, settings
-- 
2.56.1

