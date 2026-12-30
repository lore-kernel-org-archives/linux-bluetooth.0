Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798672795;
	b=IWczmIIj5wtnveSapivpT15cZjs2GOXllQDS2/I9Aqqyjrak9PISx0HHNZ9HAp0wK18w
	 mULsaZ31kP/8ulv1Lu/lfkaJtpcB1+EyRxjUWIyVvPoov1hf0PGBMjJrdD/ug5AWPhbFh
	 wXK0tSuOV6OybrfM0pFD5ntKpg2uiTJ9BOLVGRO0wis0QQ5e4KX9kDWuLTy/c0YiVJ3Qr
	 rGTp3IWj8FyApgkMHprgJi6DKpq11t5VJE/X0HWQUJE3t4MQQa6vdqPAApUkTf60F1vkR
	 jCKm/NuEOPbACEPLETjlBUZ0rTBqpNFembY3AgoFybiTzoy+Ob4UIZ9s7S0EIzIKpAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798672795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:From:To:
	 Date:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:Cc;
	bh=YUhI0bTYq9sr7XH/4VWNgOu+YZa3c5hF5b6vOILo1yM=;
	b=uwyXtTbdyQz69W5IQUf8V/LqQuGKvqUaE4Gx2JdQNMW5vr1V7Fqj0ALcqf/sLu0jRtG+
	 UBpXb6uAEHbMbIZgAJn0wSCMSz1XdN3UOueeW4HOlmhfn950dAgu2jEcno6+BsOhiiUQN
	 k7rJ/qdA402OVv5GOYIj06VsHnzjTFHmpTX7oDlzyPaxR0DrOuOqAFYJ85fB31vNaZQl3
	 5k02/yAkkuY0YuxwTuTzm4wX7EtJy/8/CUK18dfhh0TJbkyQRUPftlEr2R2FZ+3JzQwW7
	 ckQbbQ64TBI37g79sj8eIb8iwIft5IfTk5GwXRTwWOoy8F74QA1RnwwXPMtQhZ+8rZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FW7hCWkt;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43466606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 23:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43466606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FW7hCWkt
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so6139875e9.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 15:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798672794; x=1799277594; darn=vger.kernel.org;
        h=cc:subject:content-transfer-encoding:content-type:mime-version:date
         :to:from:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YUhI0bTYq9sr7XH/4VWNgOu+YZa3c5hF5b6vOILo1yM=;
        b=FW7hCWktyc/fLhQokcV/W79mPcyU6ChTbmj9Uj6PAlwq1q81Zrg3T9UCOYl0eJ14Yj
         jW9Et/y3v7oIvr3qVmkO02uxVNvLaIumAAZXNxrWQUFvmikz0Po7LXWC+JVdZHEnk7Fx
         I/0qxD33s+igtJsVuse+jBd5zuVQQX8wQ3F9W2vLI9TREcwyy5+8ExwZdth44WHwmDIk
         ivquTZXdYTRcF/jz2Q0/eRuPp99vRgbTsWy9AzqClIWRCxYkpNlMo8+bZ0h2L1QkT3lk
         CY7bZ1ulybbS1/L+G0WsOdII5HU8WcPXVwtMsuupbCN4sVfAn9fqAhjNpIfXkR3Iz312
         9xsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798672794; x=1799277594;
        h=cc:subject:content-transfer-encoding:content-type:mime-version:date
         :to:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YUhI0bTYq9sr7XH/4VWNgOu+YZa3c5hF5b6vOILo1yM=;
        b=mXOVfv0SdgCX21LzRGWW8idddzZfRFrtUR3+gmGrRjdR3E2P6YzG3XWVahEDkTwLww
         bTItSsFWwImpP/chI0x2jm8L1jaLgJydfCh5Zr6OMkhCv1Q0dLxzzjnxExvYzrAlql0+
         WRYIhU0hCCqdTuDY1SbwgkQbud1+veYqJUnjuuT1yUcoYDU/ZUhTTLv+rnJUm/suZVTI
         yUsMaHWDEPILXE6LL+0hmk1SABjwpkOimVjLgT0ZCyoduGWXeSK38TKsQH7W5+SI9L60
         URO29A5fvhiMm14p4tMV4MFcMecRdYbJNKp8lTK1jelx66+OXvyFKP+txUBrLsztW82l
         jrIA==
X-Gm-Message-State: AB4q+uF3gKkEIrkhrtut1E0eQFfEQv+kg8hBSSqBmAN955hznIdeGgI+
	y55++iblvwjIlwFN0osLFLncg+0k3NhoGQ+eqOzn7yNhirT5DgylOi7q
X-Gm-Gg: AZFdTZeaAqzwlWs1ZxMzWHvpcB6EyL1q5HYTagiXi9T5aQycM3m4btXq21XSHMsa/BH
	IstbJMg0DUdHY83qXL1YSbx3BgQjeGrsAzcffGqrkOzlOms2yo+pdPTnQMmlPi1tekBpNBTwJfo
	kTAfyPRllw2B90a7xjXqO4FFH/Enl9FrMvy3AbORHZ0o7FcmMGVkm3eyuQZ2YrN++dX+IjmQ4Ub
	7U9w52bZ2c2V6I9ubPIh+/f01KztWoM+BskeXcgSgjz7PvBLf425tYPR342tTylQyU12NpAddqe
	ytlTb53/HjfgTTyPuH0Bv5LWq9WfTgizczE8AJNSfTbD6jXXHLtN1YeNHAFyn7PPLiL/GpdOunY
	/lEUWdQRKp+GXln3YJqQC2LYj+RJ59I4ZbNCHvd1+pHlvRT0NKy4znf93rpW/9QLSnPMhLkuibh
	X3irX/J6ixWF3rDWdJkWSrGQ0x6YUBOaqMatcOTI8WVfAAShFxC1gqSZySOiv1dwmQ4ZKxCrh1v
	bd8YW0lKMcTEuD04YxPs7F+nIA0VHdOZl+6mpBCtNYR0W/MN+Iq1I6IJwXd8USZzzcRkJWNfUVl
	+MDKnQAhS5qCm8xKl92F2dYXfISVnB3/DKdxJYhm71R1gLDa
X-Received: by 2002:a05:600c:4688:b0:4bd:b787:3d6c with SMTP id 5b1f17b1804b1-4bdcf8c0d86mr459690775e9.12.1798672793527;
        Wed, 30 Dec 2026 15:19:53 -0800 (PST)
Received: from letter ([2a02:2f09:3912:2d00:dec6:f0fc:757:72ea])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm879548985e9.14.2026.12.30.15.19.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 15:19:53 -0800 (PST)
Message-ID: <6b359199.0aa58186.37a650.f65d@mx.google.com>
From: Rio <caffeinelobby@gmail.com>
To: linux-bluetooth@vger.kernel.org
Date: Thu, 31 Dec 2026 01:19:52 +0200
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Subject: [PATCH] Bluetooth: btusb: Don't ask an AR3012's second interface for its version
Cc: Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, linux-kernel@vger.kernel.org

If the firmware of an AR3012 isn't loaded yet, ath3k takes its first
interface, loads the firmware and switches the device over. The device
then answers nothing until it reconnects. The second interface is probed
next, still with the old descriptor, and btusb_qca_need_patch() asks the
device for its version. The request times out after 5 seconds:

	Bluetooth: hci0: Failed to access otp area (-110)

With both drivers built in, the boot waits for this before it mounts the
root.

btusb claims the other interfaces together with the first one, so only
the first one has to be asked.

Tested on a Lenovo B50-70, whose AR3012 is 0cf3:3004: the timeout is
gone, and Bluetooth works as before.

Fixes: 803cdb8ce584 ("Bluetooth: btusb: Apply QCA Rome patches for some ATH3012 models")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Rio Abaco <caffeinelobby@gmail.com>
---
 drivers/bluetooth/btusb_main.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 95398e2ca..faa169178 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -4417,10 +4417,13 @@ static int btusb_probe(struct usb_interface *intf,
 		struct usb_device *udev = interface_to_usbdev(intf);
 
 		/* Old firmware would otherwise let ath3k driver load
-		 * patch and sysconfig files
+		 * patch and sysconfig files. The other interfaces are
+		 * claimed with the first, and are not asked: ath3k may
+		 * have just loaded the firmware, and the device then
+		 * answers nothing until it reconnects.
 		 */
 		if (le16_to_cpu(udev->descriptor.bcdDevice) <= 0x0001 &&
-		    !btusb_qca_need_patch(udev))
+		    (ifnum_base || !btusb_qca_need_patch(udev)))
 			return -ENODEV;
 	}
 
