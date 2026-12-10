Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921447;
	b=4Ul4kUxV0Lx2KIr3i3Qb0Rajb/8Mygk3Nw+IKoAQGaJkGO2KlAVhB9M48krxrx0mxWjH
	 uEsVAhz6gGVyx4hmbcEKRwiC7SjLaao5lOJ++UznYhXD4KFXi1jgXeqHWN7jBqChL8JOw
	 hQYT8c9DoEDRpVuW9uSw9JKVRz+QOZ5Lw7Wtzgpub5tIeYuqhslnvd7XCLpDTx3YEgjnx
	 pfS/3htO+TFYNdgIGNknBEEVJ0NNXnesSmEgqNyQcX6QuMXSnwE8gZXcUl4RTEe5kj7kA
	 1iCMc9gUm8tjkeI8d4GWcgW7aWHMyWN8PEVJpnqe2I1Rdyx0RHK/cQzgsytbBRfV4nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CraWPEHi5mDhcY4/d/tnibO3dh4Bw1fvqY/iHS9RVL0=;
	b=PBNxJdmXqZpbUm0fSROXbh4X5QsJbchBcjuSodkI/qjWYMD1ccQIbgu5+8y3iUzEA+CW
	 0OkSkib9i5n3tCQnNxMsHxgZWWsUUD6TROkgNiHkHHk/ORA/N9QO7gYCNcprqWzvg7GpE
	 qAh2tx7ReKsQ352DCHfq8uHYiDt5SYUGC0eAUZc/Ai///QxJ6IGGyB+UzeqdHbI0TZQC/
	 xnfY28oMV5pRpROTdltdUBsr/fVoMnegGVEmW729RTxhjcHhZjfDBh1c7pmAMlx7RAO5q
	 dcx+WyTE2TFs28TDly6lZbvj5UA1naV+OEfEQaZSZL3Fz7mMnBmQU41IM8WhR+mtulg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oQFS96KX;
	arc=none smtp.remote-ip=209.85.217.45
Received: from mail-vs1-f45.google.com (mail-vs1-f45.google.com [209.85.217.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E343606A32F
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E343606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oQFS96KX
Received: by mail-vs1-f45.google.com with SMTP id ada2fe7eead31-7cc2bb73cd9so31662137.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921446; x=1797526246; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CraWPEHi5mDhcY4/d/tnibO3dh4Bw1fvqY/iHS9RVL0=;
        b=oQFS96KXBEk2c4nxz5WOjixAjI6N0Bk7qD2FKrVhZaDLnpTMQxMbX62Sn6DHoo4/o6
         YLDWZt6fnJuWzUrAftNAOP+eDxJZ0O16WYmCPf+9iV/UyjUzEueOEp4KY5/jqHY18ZfN
         CAmNAkQt4VygVdcEMwxJsQuDm2Mz9r89jpfVnE6b75r4G+zKp41sKZA3NMorlzIhSjLj
         HMMhMd66C4HkLVURzdOiXgio3nyjOGL3xxKuCBTsFV3TWmr33B2Y4WSntxnZT4V2qOZ7
         HmXeyrXxJWfwkiTJ8omjaIaB36O9DKpxP9jg24Uq8SGkHEQE2hzrnXejenBPNSdAi++1
         G1TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921446; x=1797526246;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CraWPEHi5mDhcY4/d/tnibO3dh4Bw1fvqY/iHS9RVL0=;
        b=U8V0Aea8uXfcp2E72rU1LykCnKP8pc0BbCAWSRmlLlttT3oiRJOug5b9iDuRnRjwPT
         KBnzv5t5L69E6fhREMrpqsfj7/p78/0R5f+FIjx1nWOw9k4OYUmJlOrdsXIgFibHdx55
         I1OsWCwlc7BLNjKgwbJiPPQ3jBt49DHgLLa67WppVfgfynLNufoK6OnRC8zipSlyLHVR
         zkJFX5MMDqQA0jQWks7HDFf6i47HUjWJWiHr5cgZx8LY+NhlQmIj0M1kvWV6hgFE8UYS
         PDa1+aSoZKbFAYQ68uK52ZnGe81R9Jktmzu92zNMICY+NV9jBbULHX64dUV27kV+vA9w
         27TA==
X-Gm-Message-State: AB4q+uHN7HzHkMR9I1Zd1qil8qQrk0Gmz/Ch6Xog8IbngegtdWUdO0UK
	qZ6JyXwaiZrvRN40CAzSButOxKWdCoIYIaZTtiREgxQWKpd9wioBEQrmMQnP6m+C
X-Gm-Gg: AZFdTZfQSVQFocF0EbXh5trzsX3DQ3ASVkSLj/1DrsTSrfon6RsvROknXjq6XpIlbRl
	eiVdJHo3MHcHe7oXrAevVjgik3cfD4eXLbIEvhLIqEuWLdYCxASJmxiWxiysCxrr7P1TTlAnI1j
	kD06iOriPMZMoLlRSIcaIbGqM4xUjNJjEaeuT6hxY8o4kn2JWQbe8H6iHOMOw3cs1ZGeMcHYLRZ
	ZSDZOZBv99bPTUpqVpnD41q5C1LhApnt50NGUry/kSmXYSxZSUMdzw1p4IaT5ib8zC7Li/dyd47
	Paj0Yabi7NTGu/pN192d+Z8vvnBrtGvzmJtQZDYIyQu9D9JHt2r4vi08y3amSMNUiuTPaV/IBjU
	x76yYINT50ES8cYTNM8WFKOe4pwnmZlf+IyaQNRhNn4jijHF5Q/2Hodn5zkxw9bDj92bfPJtCVP
	ruGlvukYE/6qbK/nLXKbmBIybhkOQLz2KlDr0cENoqb05UQe+MbaNvor8DAoOiEf+SXRspI5KKG
	69w2J5uD5Eb2rEbD67v/Y74TUokM++3+gFJjQopVYff91ZNkfdulAkIVNGcdaokVe5wvbr+42IX
	L5jkEgtKlwp7cQ3YlyHnPMBzbXo+xxDe1jLpNU8P/rkz0cUGdzyegU7AsjnkcLlIDcYIuLq0POW
	rpyDhaJdOPnaXCBIcREvCfM76slq0K4YJ9Wx0EksEW8TwwThoZzIRQTA=
X-Received: by 2002:a05:6102:4414:b0:7c3:9a36:bbda with SMTP id ada2fe7eead31-7db48ae0095mr4198466137.5.1796921446254;
        Thu, 10 Dec 2026 08:50:46 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.45
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:45 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 37/39] doc/functional-gap: Document controller mode test case
Date: Thu, 10 Dec 2026 11:50:01 -0500
Message-ID: <20261210165003.3579200-38-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210165003.3579200-1-luiz.dentz@gmail.com>
References: <20261210165003.3579200-1-luiz.dentz@gmail.com>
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

Describe the controller being configured in the mode ControllerMode sets
even if it was left powered in another one.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-gap.rst | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/doc/functional-gap.rst b/doc/functional-gap.rst
index 28ff371adfd3..acb6b9732d49 100644
--- a/doc/functional-gap.rst
+++ b/doc/functional-gap.rst
@@ -255,3 +255,22 @@ test_gap_rfcomm_power_cycle
 
 :Notes: As for test_gap_discoverable_power_cycle, the controller is
 	turned off with ``power off`` rather than **rfkill(8)**.
+
+test_gap_controller_mode[dual|bredr|le]
+---------------------------------------
+
+:Setup: One host, running `bluetoothd` with ``ControllerMode`` set to
+	the parameter, and `bluetoothctl`. As for every test, the controller
+	is powered on before `bluetoothd` starts, and may have been left in
+	another mode by a previous test.
+
+:Steps: ``mgmt.info``.
+
+:Expected: The current settings include ``br/edr`` and ``le`` with
+	``dual``, ``br/edr`` and not ``le`` with ``bredr``, and ``le`` and
+	not ``br/edr`` with ``le``.
+
+:Notes: BR/EDR can only be enabled or disabled while the controller is
+	powered off, so `bluetoothd` has to power it off to switch the
+	mode, which it did not do, leaving the controller in the mode it was
+	found in, e.g. BR/EDR enabled with ``ControllerMode = le``.
-- 
2.56.1

