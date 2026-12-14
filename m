Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281440;
	b=n+2TJzbXtG0M/zYnbDE8yOvcoKeJrB+3ZvLlt6gLr0oCEvw2U+D8RZ8wCeTaOSIVf8z6
	 yK5G/FTPh9AiMWGjGhk5nG9uTuIdzM7X4lQFqR4HAElxHw8FX8r3Ee/yhgO7Yayo/Bz1o
	 N+U+BtdQdR+UBzt2UhN+GMxf06TmqcGC2oAtX1ct5YCkRJL3YM/Iu/51WrnAnSDNtPBBl
	 W5SMI4EfxiYm8s6PkY0m12J0U0ud50Q83hoXkoJg1ZRWNuDDOl2eKDGPxpjXfSBkdkVEe
	 ic4Wm5rojyjFeiP68spYJGDJ7FFYEFNKu7K7ICmJS5uw+ImLyW2YQFP1+XVvPhIw8Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XZcSe9p7hXPtKtsTqEmo9q1SAx8MrqqZFBL83DhgVy4=;
	b=QfGhuXKKtl4DacHQKJSh6ysYpLzRgmHB8O7JdTXCIl6jRFy8I3XbZQBx4rR7PJXIWWs/
	 i9Ln5SZbdPiKEsBLy/uZgfrItczHo/GXlgZtRDDubpK70Sj5+6mJMOrHsdlJ1eusVrNNN
	 ExXYCZvANWXdxWAEKd0DS1bSFuBQE5yr/RTjvtKT93BirMOV5tBxORI8k0t/Og2mXZD41
	 jbMRtGbmV0u3dogBssH4uB7HPmHnJfzkhFKO7kCGLN7CsKfEVK9CoC7tvu52ELDchM5d7
	 /CQ4ocm4DgwSsNZDTcguCE6W00OBtIxIWtULhuP0jdLKKjG+9sLtge+zWOM9k3WMS9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iieZWoSM;
	arc=none smtp.remote-ip=209.85.222.52
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F265606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 20:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F265606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iieZWoSM
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-99c042cee7dso2155875241.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 12:50:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797281438; x=1797886238; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XZcSe9p7hXPtKtsTqEmo9q1SAx8MrqqZFBL83DhgVy4=;
        b=iieZWoSMq9i2FVnpQGOL7tVqKYLU84+5gSTaWWUjMptlRyfE48UutVxW0uyUJ/nLyJ
         1RzA145TUPJ2UARI8uX9t2lweaFxiThML70aX5Zt4SLt9LHbjkx40HBFVWk0Z73PPqoS
         adPeqBG59TgF4iGXVf87IcAWEORVTVwadAoMNwfj7/7+CkX8TffwZarRW37+OVHgl+XX
         Ltf8k/3e/yva+gmRbUcblxtquqn4FhC5ElmytgLWbSFZS1tEfnLpw93SitVNOyc7eVdT
         KmUWSkGzSnpZud8IqaqGO27JWWNv0Htx4+4o/wYKuhpnom+beQRs7XYaAyLgH/DcDabM
         FrDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797281438; x=1797886238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XZcSe9p7hXPtKtsTqEmo9q1SAx8MrqqZFBL83DhgVy4=;
        b=E3keTNsGcSFh3O0tc/DPM/hbx4hLBsQJMMO4PaesIH8zWQt7OVkV576WHHrcfLwbrW
         +fOOG8H4Y+NipsMmfiKwgQOgV5S7f/VB+BHUgvozrfY8idj4YD/EUBqBs2R8uJUmw2de
         1RJFBjiI33aRY7amvxwPZRokMlgiet9tL+vtZfIqp3Kp63avE0mQcnavLDhBqeYCLZvg
         tgKOJFEAmd8fEMLF5q5+agVKqDa0fXXIuMLn8gk0j8JfZMflY4uHAIBlDjpjPkXSwgIJ
         hSwmB1g59NVqWt+n6bho5DTtYgc0UPc3By6eTwIBUw9HBIauifEoc122raqnEaRG2P3r
         JcjA==
X-Gm-Message-State: AB4q+uHblMGGDBEOzp1H22B8Y66XMr9GzQs6zYgGERSZitdFPGWkgm3J
	PeWGhW+Sijnu+9nPsmE64Hob/NuW0Tsa3n96ZjVRUS98LGCUCR4IN/P+o6cxRGta
X-Gm-Gg: AZFdTZc3m2Lt6TIyd6RVwzac4V/47LQ6eIneOwNj4w0PKe4p3GNLBI3iMkAQC304S1Z
	qXwDOPWEeyYAB8ERPFza+fPVZbBF8/X0kPymQAj7/PBJZei3Idw0DpR9HZLtRINuxXhLtowutzE
	uoS0k6v9rSN/a4CymoAwsgjtnxwtvE4GKHoWt3qAIY8WJl3P2oDJ1mwADxZJ8LWWSFdoOAoS7/t
	V8Lo8WfcwyvNTGPI5MPb1/Dl0axTqcsMxXYXTUk0YunKKcQX5TtMJAn0gh4SM4sVA4MDfkkVE36
	JenigAxDODl2uGSiUJlO/n0PSsmRahJ2qSi87hIme3wdLRrnlsN2vUPvgrYtDGrzIiziMQCuUzX
	wgX+/ishcaaN5dtt/GuSoccI4UDSn8er2u0v0CFfhaRYCfgRM9yB5zMr/HVpwDzKREM0OFdWrvW
	bif6rFnVGyeosKZd+GUOPOwqF5hu2M9xO0AV8LDhbqDu/fSlz2e/Z98B6TDGI+IPRxtxjge6/9m
	NXloVJ2eUCd2JeSoan8lJzZTuCGI4/rjwYVuT8JrIDdIyXTPBYOyGtaLBAsCNt3txLuzyo++fth
	Z/f7LDcrpjq2Lj4dq1qYKkf/F8IjYilt+yvv4NLkVZ1l4DhHmU2BToZEntX1V6g32hYPniUQnjS
	mndeJkP1grHnG6OHvZ+JT/UiqmUMZx/l2SgnRHZ+hxBZnrk1GyGR+OAK1FWx7a2A3OmGp8Lhlnf
	6V
X-Received: by 2002:a05:6102:4192:b0:7d0:6e40:f3e2 with SMTP id ada2fe7eead31-7db88d6d197mr4769312137.28.1797281438582;
        Mon, 14 Dec 2026 12:50:38 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbbe2deff7sm18401137.5.2026.12.14.12.50.37
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:50:38 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 1/2] doc/mgmt-protocol: Define discoverable timeout handling on suspend
Date: Mon, 14 Dec 2026 15:50:25 -0500
Message-ID: <20261214205026.1370609-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214205026.1370609-1-luiz.dentz@gmail.com>
References: <20261214205026.1370609-1-luiz.dentz@gmail.com>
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

Specify that timed discoverability expires before Controller Suspend
and that general discoverability without a timeout survives resume.

Assisted-by: OpenCode:gpt-6.3-astra
---
 doc/mgmt-protocol.rst | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/doc/mgmt-protocol.rst b/doc/mgmt-protocol.rst
index c4e1421e3a5c..3de5b1380744 100644
--- a/doc/mgmt-protocol.rst
+++ b/doc/mgmt-protocol.rst
@@ -387,6 +387,14 @@ Timeout is the time in seconds and is only meaningful when Discoverable is set
 to 0x01 or 0x02. Providing a timeout with 0x00 return Invalid Parameters. For
 0x02, the timeout value is required.
 
+When the controller suspends, a nonzero timeout expires immediately. The
+controller becomes non-discoverable, the timeout is cancelled and a New
+Settings event is sent before the Controller Suspend event. Resuming the
+controller does not restore timed discoverability.
+
+General discoverable mode with a zero timeout remains configured across
+suspend and resume.
+
 This command is only available for BR/EDR capable controllers (e.g. not for
 single-mode LE ones). It will return Not Supported otherwise.
 
@@ -5336,6 +5344,9 @@ Controller Suspend (since 1.18)
 
 This event indicates that the controller is suspended for host suspend.
 
+If a discoverable timeout was active, it expires on suspend as described
+in Set Discoverable.
+
 Possible values for the Suspend_State parameter:
 
 .. csv-table::
-- 
2.56.1

