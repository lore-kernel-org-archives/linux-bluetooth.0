Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005904;
	b=OiWF21SzBTQWndYA1hoc6ViSBUWTVyCzeWIysWZpFW9zQDwG1pAaxgHxy9gJ1sISxVXQ
	 +wtRdHn6pEntz/2UDtdY3oWX6Q2p19/4E5KZ4VfrT1wzCAM7b8/Cy87ADGpiTDm54121E
	 SI6k+g8wnD4RHRSWI9IrHl3HTKPKx/lNRzI3KExjICDiQudeRjLhG7PZjwXTGrtZCyVWr
	 LpqLedb/sokqbOcry0ubOa8s+01J6Uyb7SeTK1iaB2KMeRwuS24kwtlgNCJPeN73wZ6w6
	 l6mSrno04sqb0K5mj7X0WigUIYiCoLgieYUdB0yGo2Xy7ASX1B/Ml1hhy92+PBsp79A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TUz3MOVOeXlCdj3Spfg8qnXxwXWNf9+DQSXY4AFgE7c=;
	b=qquCJd4tFM2g6P5OE+OsCZKgQqskXFHanlNuORaWB+/Zd6OvyGlV2L31eLUJ1x0mAPy3
	 LP/4PkNeG5C21l8SyxvQxdV1zx0NkIsYAjfV8U15QfTfUcjjheK58mNpbPeyEHEHVK7Ts
	 bJ7Kh8SEHuNddZ2HeDowud5mg1Y+LMj9xpy8j/mHgX1P2lWT6JSgeQBGSEHS1zDKbTXEE
	 ggeAk+MnOTFaltQjUF07aTzEf1dWNImz8qXP0x8msmn/N1Wi5HtKXCjNInZQHocKbwEHB
	 YFU3aksEBLPokQUqMI0mT4mqW7FjrFERJYXkJ1qX21LxfL9dIQigTFK6A21/1uzkVPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=arRUIqcx;
	arc=none smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB0FA606A693
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB0FA606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=arRUIqcx
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7db2031924dso684928137.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005903; x=1797610703; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TUz3MOVOeXlCdj3Spfg8qnXxwXWNf9+DQSXY4AFgE7c=;
        b=arRUIqcxI967e1ZTciJgN0+LMfs3QfkFKYaiJ77hdow/CM0atqUK6mtnDUMc1Sx/Qn
         0gy/cAKe+UG9OmcP0L2zLuWMk7S3kFJh9h1ZlW1AI8/6eNHx9W8L9fp4xHI5vtR3ZwOv
         7OBVAqSWPXDVw9h8ucR76ERfheBEEKn3MOiMeo6iFarZ/6jW5ldhnw/4XXDDxgTs+M2Y
         2DWHzhhyGhb4NSrzd5iv2SGSig3bhfy1JUBhTndI/p82ByywkjoIptsYtgNaUptJCtuv
         av3qDj+hT2smA/Jn5nj6sllY+smmGCy6CmhU55UWY0RsbgUFyzuMfqlQ+R/KWqWJGau0
         hSPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005903; x=1797610703;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=TUz3MOVOeXlCdj3Spfg8qnXxwXWNf9+DQSXY4AFgE7c=;
        b=uDdW19xZHZEL2sHjKAG8cjweuzrsxi5n16nwQSJLWjepGPilARJy0Nxw/4ub9p9qMI
         eBCQi9E/xdPsuubQ++S4E3KsvgWdd+RjGiCJSP/ifP2gthVU6lLKaH4lGRyD6EDAACss
         CJNq3wU+tO9yOppv59AONcDLj7yU0iuT2CqbFuAZkLPoAU30dYnl5p7TuF49lbfQmmvK
         RoD52u/MOCkJLK1Vj4Hh5Z2n75sXayukU1PvEhPqkDFJxSTmXSdye0+Jaq1d22K//Uvx
         j8uamSJRzE4QmmFpP1XEPgWhYs13LWi9S0at/vdECruDKKKfZU0evIhxpw0DRALcoQs0
         c78w==
X-Gm-Message-State: AB4q+uFif7VzG1eYwVyQtKL4naOO9lT2PdQLO1KDcdqqKAQQnpzS6uGl
	Hygc7FARNXGz5VHRLOusJHeQZdfNWBS2+BtSHOa8+rrzU6vraywlri9nALcdWCKZ
X-Gm-Gg: AZFdTZeN9Cxk1mOV4xVfrOC2oshPPCVGAcaF4gpxBjzVrT5pDMNmuCYcT1+s36Tt7V6
	lF5XxvgIWeccFCA/RxamOmW089o06bzn5jWm8IWlMcFyHSPBFay0g+CtFH9MltofG6ujKBuC1S+
	0c8NBG/eEoisIlEBYb3iR0pXw5xih0onXEwwrlWFWAX/Tu22+EdvjcSQ8VqE6D+ykrgV3vv4FO6
	27heUNd3lh0ObZbEOzjeBHGzsWGSyzDUj+H/U6BYmQem26W0p6vCH7d3zTR0uy6G+PAtMJi5ECI
	dYi+9c3NsUVGyHYDBQv9CibXQf7bW7a0lWkRIf/XCZLOAKCaSzMVIkzkeSPYORHGjN8tORQ5JtV
	XdlAC3Dx6ZI64zCPWuVFtkE+mVR2MtRCqOUCPc12PGZ+NqSC/fJwruUFSOOS7JIDZZ6lYV3D5jy
	Y9VNdLkLVAEYxTpwcZ8Isn0SZO2VRH/tddKzx/ITig/Bx0CHlyBTXWXAtqcZiZPFCYoLRrKx+SS
	IcimF3HPSlKkxmUS98xImY/jlXt/qm5F1FFyHpOhk9b7RVL169UMat/wwyxkuogAyAjP9srozK1
	xPjeTCYcOcvp8Le1fG6ZnTxz8XK+J5Pea/1JFq2xh+I4sg+Ql21ldnWsVVJwG1sEZzBg5C2rC6D
	9jQyAIaQxjg5jdkxnhlS58g4qb2NhVJaxYHQ6up6VmhlP27GGC9vec4l0aykq7NAltsldjZuxil
	UO
X-Received: by 2002:a05:6102:5094:b0:7d2:7654:86ac with SMTP id ada2fe7eead31-7db72d920a1mr2592589137.4.1797005902882;
        Fri, 11 Dec 2026 08:18:22 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.18.22
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:22 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 38/39] test: functional: add controller mode test
Date: Fri, 11 Dec 2026 11:17:42 -0500
Message-ID: <20261211161743.4125097-39-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211161743.4125097-1-luiz.dentz@gmail.com>
References: <20261211161743.4125097-1-luiz.dentz@gmail.com>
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

