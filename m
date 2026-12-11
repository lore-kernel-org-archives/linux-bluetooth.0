Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005902;
	b=QWbRmdX2N/oYTTzncghmE62+09/vuc6Sg/JoZIcEGThgY3ZbFRG9+43JK+eEahU6D3g0
	 feThnz+k0D0L6ICgGRoQ7XKWUpH/4oYY8BZ3iQmBP+zSsuHMPpY9F5PkaxBFmj5FXHYPf
	 NdglBDtK53LKyTk/W+hKKh/E4NUjVyRb6OjlOGjDozdFatGZZvcJUk0k4Z7sKaI0fbhoV
	 vIBh6vIGlp+mJ9fNGLKqHXkakVOW3gBxD7Yku9KBRDsYtDqdjidozRrJfa0RLBSJxWmsY
	 6eS3tIffKC1gonRC49jx+3+PcqdfZsoX4Mb6oXkwWWozfW2NS19XY8Wna+THtb39Q6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KMHbEPvJYCgmlzawe1Tgtgs7tDVRxFjKnhrcYOjhwIs=;
	b=S5S17IdHB8cLpfAyDCmNMgnjcWSdLfkZuQ+ekWk1IaooT8T3l1rwJofRT+rrUYBH+EeJ
	 q666pDY+1oFkXkKN3tQ+Y/vERZZcnfXTlbe//rWz3hI4yUFOcHeSw05Z/MaPeD8fZSaom
	 I11fhE0ShpBOgwqURIAjIzAYBLuiz6eS9BBmOx8csVla0VGJ8Bwe/3R2eriGjP8/lbhIZ
	 HeJYBqz0Lrb7kQIPIPdVTJDhZBI47RfMjzMV3Ny3MPN1UhcAHXD+uPOvZBnyLWTcHWaws
	 DfcIkRpw+khTYoeCj3tVqi/8f9ve1t8nNBWM25RDKPcb2q/sKGrbjNeWWxNC9GY6+Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SMJxD9N7;
	arc=none smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89718606A698
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89718606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SMJxD9N7
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-98301b325c4so352830241.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005901; x=1797610701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KMHbEPvJYCgmlzawe1Tgtgs7tDVRxFjKnhrcYOjhwIs=;
        b=SMJxD9N7VWmEv3cdJHGqc1QvPpgXDHDMtx/bdjAc2LUbOdLQMCyzTqNEhtpDWJZHn/
         ArawNLCW4GvmQO+YkI6CiamNNUoq1GwOFTy9qwQfSsGz5TtRWgT2fXNItpB4OIt/YdOP
         dLtbzjWdFkXFEd8HNu2ZrQyjtO8W8Va292H5VxR9LBLsj97uKUIkc3BdGnzOBmoeuJiE
         EHPORrm0M+4MjN3JG9FrBVgW7UYSDxtsV40B+COJuaTkFvZNI9DbZPUmN1PV/lRuQuFt
         Ra7l1+hOY9OBkhklGr0e9z+KN5SyldaeOy263F91lNgOPLevJFjh3bsqx3sZygzmpz+o
         jxJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005901; x=1797610701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=KMHbEPvJYCgmlzawe1Tgtgs7tDVRxFjKnhrcYOjhwIs=;
        b=yLXEtMCUHN+8P9Ylzd1duG2v3Yri/uilRwNlnqS4MOzeqIbbzbEttIIbzsdabDiuh5
         PoIbdi8Ds1F9UrHK0We4DPRe6mrJeyGJ2TSsgi133s2HH9LPrOUP6RGkRZapuPbWZ7Jv
         /SExLyNXO4gm6MQds54Q4ftYMU98+dNKuNgGM1etaba69d9FdXx2ENoZQl5+xBa8CBzr
         OksyrOCxs8FRpS2z4hnk+QrmulNEiDdqkl+L1ONKGmbnkOJGJZkuQi+QN2EVoLa/4g5e
         OHDZ5qd3SJITMtrwWW5ol4bS+avaezNhK3OLk5vRg93m6Fqfjw1FztpuvUti89mFcjFO
         ct6A==
X-Gm-Message-State: AB4q+uFTrhWleVJ9Q2pq+sgmPHzvkpmAl+hW5UdnzKoAUmgEc7HcB2oH
	vxx91JjuIRO98M23TRfnDyn4UyYPGkNEPGVME0D15j+bDXra++4rbXP7BNKzyULD
X-Gm-Gg: AZFdTZfa7esGFd7WFFNkg1yZiH/xDte3nZVZzRT5EJJA+ZjE9eDG1UzB2ONOqib3WLb
	A1vJCWJf0VGdWImWZAT1/xx2jEOlHfj0eWggB5FU2NAQuTTN7Dolv7nvELFUv4K10VzIFAB78xk
	2tHeBe8kpHmV/ykltK3QeG+2VpbxxmqoSRHvmpbOT8zHqxc1r9tRJv+PravWjKDtAOpvR+7YYED
	ZESSnrzXjELPokGAOjs5bWdzMXmyOKJ2E4D8OVHw25vj0EAI2pGW6WwQX6iSX5x4BV9uLB7fbl/
	+vR083H1W3xCLFd8sdHB8m4/U8nVtl5pt6EnbmNT0CrhqesTZWaZVOq/faa49jYNc210PYiJ9GC
	g6sHPArwMgBGaStHwTYu77CcBvFcIFCqOSWCCS/WsgnUVhwVFwBItVYduRp/+6xBzGGJ38ZJtSx
	aKOj5hlo6MFCigT+Xl2kt6IVHSH9MPBlzTQ02P4jkxD3KW5sN2TXqAzNkr/xDvI+bANtLPg5u9n
	yqQWZUbaZMaGoxmvpdsahzju1uH4nBo9JZXuKzBWoM3ubjorx8TtSHWhSElJAuh4TwAvyIWGMrH
	uzcKH8njvr3PQCSblCoZsAYCrgyt29pg/MNEhPt1kPuIQJac3I0UjfjXS0jqCDYd1qfV5K6GzcS
	y1v85M9OC4n4gYACSXByp7ix7gKzoSIJdaVjBe5HasExkWYAn0WJQ58E=
X-Received: by 2002:a05:6102:80a9:b0:7c2:5692:1917 with SMTP id ada2fe7eead31-7db731717a7mr2390708137.10.1797005901489;
        Fri, 11 Dec 2026 08:18:21 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.18.20
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:21 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 36/39] test: functional: add unicast with inquiry test
Date: Fri, 11 Dec 2026 11:17:40 -0500
Message-ID: <20261211161743.4125097-37-luiz.dentz@gmail.com>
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

This adds test_bap_unicast_inquiry, checking a unicast stream of an
initiator also using BR/EDR stays active while it inquires for a third
host, or while it is discoverable and found by it.

Assisted-by: OpenCode:claude-opus-5.5
---
 test/functional/test_bap.py | 49 +++++++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index ba6706670423..681faf378c5e 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -1930,3 +1930,52 @@ def test_bap_broadcast_restart(hosts, restart_bluetoothd, source_script, num_bis
     source.expect(ACQUIRED)
 
     sync(sink)
+
+
+# The initiator also uses BR/EDR, e.g. a phone or computer streaming to
+# earbuds while discovering or being discovered by other devices
+DUAL_BAP_CONF = BAP_CONF.replace("ControllerMode = le\n", "")
+
+dual_host_config = host_config(
+    [Bluetoothd(conf=DUAL_BAP_CONF), Pexpect()],
+    [Bluetoothd(conf=BAP_CONF), Pexpect()],
+    [Bluetoothd(), Pexpect()],
+)
+
+
+@dual_host_config
+@pytest.mark.parametrize("role", ["inquiry", "inquiry-scan"])
+def test_bap_unicast_inquiry(hosts, role):
+    from .test_gap import discoverable, scan
+
+    host0, host1, host2 = hosts
+
+    initiator = start_bluetoothctl(host0, "bap-source-lc3.bt")
+    acceptor = start_bluetoothctl(host1, "bap-sink-lc3.bt")
+    pair_le(host0, initiator, host1, acceptor)
+
+    transports = list(expect_transports(initiator, configured=True))
+    acquire_all(initiator, transports, cis=2)
+
+    if role == "inquiry":
+        # While streaming, the initiator inquires for a discoverable host
+        discoverable(host2)
+        initiator.send("scan bredr\n")
+        expect_all(
+            initiator,
+            [
+                f"Controller {host0.bdaddr.upper()} Discovering: yes",
+                rf"NEW[^\r\n]*\] Device {host2.bdaddr.upper()}",
+            ],
+        )
+        initiator.send("scan off\n")
+    else:
+        # While streaming, the initiator is discoverable and found by a
+        # host inquiring for it
+        initiator.send("discoverable on\n")
+        expect_all(initiator, [f"Controller {host0.bdaddr.upper()} Discoverable: yes"])
+        other = scan(host2)
+        other.expect(rf"NEW[^\r\n]*\] Device {host0.bdaddr.upper()}")
+
+    for path in transports:
+        assert show_state(initiator, path) == "active"
-- 
2.56.1

