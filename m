Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602557;
	b=gyJdYYKDeplPuM35ONbFR3/vfr8S2iLqXMmaK77KWZ+E3kMlVCjPPnCkaxAbb9kraXg/
	 39zvczb155FwG9acv/h/obR7+1IGtj4I6IrfzWnTbA4i8w8qexf+BngFuszeqxnS4b+Rh
	 NUvp6OlP9QdwIqidMLIejXFIrHoGQb1rj+99xRRpqvnRZ+6fdoTXW8SR/Xt/vjoM4OQj6
	 tqAtsWKGwwJnVsr6eP8PZa7k5zGRpynya+T7wgL18iWtWksjpJodpw33A9gBRn64W+DLg
	 T2DBgsujOP6BIBpXX2HaXn1E+WGEhdelvtznfAPGH/yxhbyVDqZFTfsAQ2iUxgF+XXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Content-Language:Content-Type:
	 Content-Transfer-Encoding;
	bh=q/X7XQ5q4Rpb+7Rq9HcjmqQ7v5V/TTKamA9qte4Aikg=;
	b=tOSf6HhCTc4mD71IzcHaa9klfrbvQkZatnSVtTBnQMycYkCcEFt2u2WfRpCl1c2ozcBn
	 kP4SmLAewqpZxghuZfAqhGfGdMQQbMXPbIoJ8mWoT6jFaSiQeJMjch8OSJ6gq8e+EeDMV
	 Z+KCpLxXCpeV+w8Mo81fJ9ZHaXc9oAAQ5ZDebZQ/yQeQ8IAbk4AEYRR7tqWel0y+WLTbN
	 fs5DbUd/L7HsNXZOXooc3LBPZ5NWhiwEdBRHBvypxitkDjXDvlTRq7Ronj4E/gJsbFxem
	 ShR29HA/2eQJx9fimT6xAyAx70IEuyNrAKj4Fb8pKO/ulP8OZ6X9D/wmT403yGSswEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AdMzWfUH;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C53606A32D
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 14:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78C53606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AdMzWfUH
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f0462fc534so1114538e0c.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 06:02:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602556; x=1798207356; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:content-language:to:subject
         :from:user-agent:mime-version:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q/X7XQ5q4Rpb+7Rq9HcjmqQ7v5V/TTKamA9qte4Aikg=;
        b=AdMzWfUH7FGyu0n4EgmZtUYtqn2dIjyrCy39PkMfM+oWNYsGwR9RIOH+OU5sGvPwZO
         HWAQMVC1gDKhNyywsaNv/FvrzZBhM9lOeB78/n6NiPa/MqWP5QHHH4tvGAj2k4sGLgig
         k3cXOtp9C/rItuxLgC4M+FFf6wV4hAgLIRykwWSuKMl0QkGLmYY84/GLk/umphra5BHK
         f2VpuG8dtatLWsEurVKde373aVsbon6jDy9f8CuDueDuWs5HXxsMhR5yC3PRJMLq2dK0
         K0dzFtL1it8sDbQ+xARRAkDPt2aaDMBz64cFlEsm5wY41jeaznlleitRCx+3C696fnIr
         JXFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602556; x=1798207356;
        h=content-transfer-encoding:content-type:content-language:to:subject
         :from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q/X7XQ5q4Rpb+7Rq9HcjmqQ7v5V/TTKamA9qte4Aikg=;
        b=RLK319qXqEBblRsbYgL4MDW89SJnsKtA32Qq4A1Y+ETVyTwjjlCOrfDg03u9Zn99zw
         tKtdPGVhB69HlVB4ngprA8O5ndUHvxdMnUQzfVSLm/yRlqU4IRm0jrY0Fs5CgHq+KxVC
         wefY2tUeLRzBfg8HLuYhbdtXBu9JcAT2tGHkH1w7i0nbFLLsgCoVQ7zwti60x1ZBuIKo
         d+5soI7+uDIG29BwJLWKHwK95BGLa+7wbsjL85g4x9KXeWaGrbSmWc0jUTvtgXRZxgY5
         exNSkW5GCD5o0aufvvAOsAuzptHeQ2WHEnyEM6uWuUS0i70oPI7THnfaez5MdqWip4ne
         mxMw==
X-Gm-Message-State: AB4q+uFOBY5z0KUWaflq2hF9HSRr1koZPYq1HsGEJvokOvkmXLVYrZP7
	hYbVzENNeLAiUIWxgjFH/WqJABYAfVj2HyxlW9QZ1rzc0CltFeokvcRuiyxWNlnH
X-Gm-Gg: AZFdTZcbfL3OXdnFzBac/3ohSbZRnj9X5zPdFuv0GkWQwzRxxd1R8Tsq7rq0fdXZjQ9
	HQ+seXE/auaBUzTd9v3UGKcOf7gQDC6jwb3poFBYz04q+aUnBqgM/G8b1OsbgIkiTYd3gUkRehZ
	DfugkwMPSDwvyX5KHVYuVhqBLCYd+V8gvzHT7Klbf1vkkuQ4qrahfHN/jkoTI5IWCwFe9d/6vu9
	m6xHNsW2PXUanNKdbH6q168fx8/u317RlYrx9NJpMDnWjQrz9umm6+MR3AGEPIEE7J4vFS3lVuR
	ICqUJeZ8BfG5uI3D+Kd9rAx+cbMKynKkQmLK31Y+9ePblJ8GQhzLw4ANDWz7t4V4iCkY7fvCcgk
	2BfuNvKfTm+lq9XUXh1gHVwGUksnqgagCJtyu0ebXmUc/yozU6YWNk3V1pKB8pfO1u1B6TJCw1G
	JoGtgzlMTjjzlEm/5VvcM6vHltHSlY80Pkfj8lkG3BjLq8saKPFSJTdyTGjSzrQsG6twWFuzuUk
	+RaIvKJDtLjiPTe1iNESHu2AeIftans6NESo2r6QZJA2MpCI8iOxobOEKoOgNafvUC5zwcYJOd6
	7B55t2IixbmPPmyyh+dHxk2Ef6wjuZK0/wyU3PWf3Mc+mBlwAyWWsiM9Fa8PRWcz1XFPnPqZeks
	012VhKKo9GsaS3LhNNxf+tWLdZdh43pXplW8/y1eVasjoPmE=
X-Received: by 2002:a05:6122:d09:b0:5f0:4e69:57ef with SMTP id 71dfb90a1353d-5f1cbe9c5f9mr643816e0c.8.1797602556174;
        Fri, 18 Dec 2026 06:02:36 -0800 (PST)
Received: from ?IPV6:2800:e2:c80:f30:dea9:1afd:2fab:9171? ([2800:e2:c80:f30:dea9:1afd:2fab:9171])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a18a71fb08sm2354036241.8.2026.12.18.06.02.35
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:02:35 -0800 (PST)
Message-ID: <0cd626e4-9cee-4ae9-836c-e1372750988f@gmail.com>
Date: Fri, 18 Dec 2026 09:02:34 -0500
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Sebastian Jimenez <alterar97@gmail.com>
Subject: AX200 (8087:0029): no remote wakeup from system suspend for LE
 accept-list device, works from runtime suspend
To: linux-bluetooth@vger.kernel.org
Content-Language: es-VE, en-GB
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

An Intel AX200 (USB 8087:0029, firmware 193-33.24) never wakes the host
from system suspend (S3 or s2idle) when a paired LE HID device (Xbox
Wireless Controller, public address) starts advertising, although the
kernel arms wake as expected. The same controller does signal USB remote
wakeup for that device's advertising when only its USB device is
runtime-suspended. Is host wakeup from system suspend supported on this
controller and firmware, and is the host expected to do anything
different from the runtime case?

1. Hardware

- ASUS ROG STRIX B550-F GAMING (WI-FI), BIOS 3636 (2026-01-04),
  Ryzen 5 3600
- Onboard AX200 (Wi-Fi 8086:2723); Bluetooth 8087:0029 on the AMD 500
  Series chipset xHCI (1022:43ee), bus 1 port 5 (device 1-5)
- intel/ibt-20-1-3.sfi, "Firmware Version: 193-33.24"

2. Software tested (same result on both)

- Bazzite (Fedora 44 based), kernel 7.2.4-ogc3.1.fc44, BlueZ 5.87
- Fedora 43 Workstation live, kernel 6.17.1-300.fc43, BlueZ 5.84,
  stock configuration

3. What the host does at suspend (btmon, dynamic debug)

- MGMT Controller Suspend: state 2 (page scanning and/or passive
  scanning)
- LE Set Extended Scan Parameters: passive, LE 1M, filter policy 0x01
  (Fedora) or 0x03 (Bazzite, Privacy=device), interval 1280 ms,
  window 11.25 ms; LE Set Extended Scan Enable succeeds
- The device is on the accept list,
  /sys/bus/usb/devices/1-5/power/wakeup is "enabled", and
  usb_port_suspend logs "usb 1-5: usb suspend, wakeup 1"

4. Results

1) S3 (mem_sleep "deep"): turning the device on during sleep never
   wakes the host; repeatable on both kernels. After another source
   wakes the host (keyboard, Wake-on-LAN), the device's ADV_IND reports
   arrive within a second of the awake scan restarting, so it was
   advertising during the sleep.
2) ScanIntervalSuspend=96 and ScanWindowSuspend=96 (continuous scanning
   during suspend, confirmed in the scan parameters): no change.
3) s2idle: no wake from the device. A 2.4 GHz mouse receiver on port 10
   of the same chipset xHCI wakes the host from both S3 and s2idle.
4) After a full power cut (bootloader mode, firmware freshly loaded):
   no change.
5) Runtime suspend works. With the device disconnected, 1-5
   runtime-suspends ("usb auto-suspend, wakeup 1") while the background
   passive scan (60 ms / 30 ms, same accept list) runs. When the device
   is turned on, the first HCI traffic is its LE advertising report,
   with no host command before it, followed by LE Extended Create
   Connection. This also works with the Wi-Fi side rfkill-blocked.

5. Other observations

- At every system resume the USB core resets the AX200 ("usb 1-5:
  reset full-speed USB device"), and hci0 is unregistered and registered
  again. In S3 the chipset xHCI also reports "xHC error in resume,
  USBSTS 0x401, Reinit". The reset also happens in s2idle, where there
  is no Reinit and the mouse receiver on the same controller is not
  reset.
- The firmware stays loaded across warm reboots and a forced power-off
  (S5); only cutting the PSU makes it reload.

6. Questions

1) Does AX200 firmware 193-33.24 support waking the host from system
   suspend (USB remote wakeup while the host is in S3 or s2idle) on an
   advertising report from an accept-list device?
2) Is there an Intel-specific step (vendor command, event mask, wake
   configuration) the host should take before system suspend that it
   doesn't need for runtime suspend?
3) Could the AX200 losing its USB state during system suspend (the reset
   at resume, even in s2idle) be the cause?

btmon captures and full kernel logs are available on request.

Thanks,
Sebastián Jiménez Henao
