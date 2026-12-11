Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024767;
	b=Sdnu7jEbee9QrNQtu0/qwbynA8XkJVt0ZFcuz/IDB3DydcCVsEWWvQWNxMvUp793FKSu
	 7EhjpYcxUtzvp6S7GFVzbd/Nvm4n/vie9asuXkizBbwxsksRIdLIIPWrJU01Beume9Xpz
	 p/42sp7njzxhkdbnfTnMoN4Jp+m7CWaormWmcJlcpcTTW/ollCLYyFZpOmuXQxiNaeTnu
	 NH3n1DT3FQglfjK4atcXk9jRZOYuEcWJj/HhI8v1QLzvyZkk+Vo9o/257/5gjWnmUhyYD
	 umxQprra1fqNUDprLjHA0+iQr+KMLiQd6/2SElLYgvkbazEwDZjEMZla8NvJwQXIPOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=eX5TnB8L++A6aX0d7cI6xRgFUvx03wmIEfxyEypBVYs=;
	b=PXgVsOxlaY1M2lBtVCqIPQ/LPbzJauGHAg1zqG7QGY35kDcI75Wb1EEX+i//tAFsetuf
	 Vj7wzVbLwVNN78dlTBG7akKlZ+uVNP/7iyhBYRAzkj3ahJUrfRM0dD7V6j5UjUdf9jgl/
	 IKXdOxohg7vWdy9kpOaPlaJDAri6hoG3/Xf5IbJ3Trwm71RbR8x1Ksn53MqngyjPhVsI4
	 mqEQv49GwItgXw/q4OW3uzmxc1JZmh6l33GgiEvvXpbd8fsutre65HnLDriFTy+eDliHU
	 K50dJXrbqusE8r/GVjl/n/gHniQJ8+II2ewla2F2BSe05MMa9VSAPtz16Bob7LuDR8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHFq6XiM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D61C606A31D
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 21:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D61C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHFq6XiM
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-18818daa3e7so488364c88.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 13:32:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797024766; cv=none;
        d=google.com; s=arc-20260327;
        b=ARV0bd3jw6oUuQgOf17NlbhFCVQ1k/q1NaDLeFRcVRx1QwkSUHB1ITwrGIms8kanjD
         TehzUPQACXEcGFgXy5+s5wRDAokppaQmGjRimwwb5uSMHlybp/GaD6W0Yj5bLdFMo+gB
         X4m/OdliJTk81Ed9/64Tj7NfTw8mof+nauEoSdZNfoDk2GdAj9zZ32t/ZF3lI+516MfX
         wyHWqwaJTJ5XVoV2pgUs/4n5UNRs2Coxo7Z91FXQdGtLdARMbltZ54MUlT/3G5p0Si8n
         cutuB8q/mX9yPEPHGfrcgPmisiUdYG+cqsJiqwH607H48EHxTA3yapz1gqEKxAVO54WR
         DO0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=eX5TnB8L++A6aX0d7cI6xRgFUvx03wmIEfxyEypBVYs=;
        fh=4lGQI6056MBa4/oovMyIYaKLn+Wz/24RGvUivMmQP8E=;
        b=pD0jZgvsSykVsE0JFnu+DdNCftBm06uoAWyvgHTT5Yn14wZQk8QL/BBaA201SU6Zzk
         5YghKb29ksbND6o2tOEZ+/J4g9+1xoJ6bnLkvPMrCE8wM3aADyocFIzOplXlF4HIVGnX
         srICvUhRz1I+JLd1D/QaBUJDxRQJevcEa9fj6FwsbzvPe5jJSeG/+TXZXHYKXLyp07yZ
         J2xxC8j6I6fEF0kUMOJQQkNf6rmgvJA6X4ASjyRcIBwZ0sliT2L++1AvDKZwxqe4eq2j
         SIz73VBYivNcI0SoLNYBhydziAva4WpkhqkZfXFBWHyoyBckb5xwp9EHC9cKr+RhKGyS
         ErVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797024766; x=1797629566; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eX5TnB8L++A6aX0d7cI6xRgFUvx03wmIEfxyEypBVYs=;
        b=OHFq6XiMMELuw76Mn9W18LnxlO4ps3HXEYCkRoVx2wg7ZRXUWg1xlNz3ZLxowW1h1E
         4DH6/YXLIMl+VTN3SjcMa3YZrVFz4a5fwJ6r/COZpVhU0xCyCCfL7wzyF7aC4lx3TiOS
         elvMoGIeOoEOK/AJRPaqNPBuLHB6DXiXDo5dynuu1U2OdxeO+rJQ7kui4hcncsg2tAb/
         Fv9PBwCHkkuoezNVUiJEPYPxmOH1/OVy2atoedrZF27TCegmfel+jL0MmA6gL+y75U/3
         exZPnWTzzNSM3krEZWeukwb47edQ12/SYu+95r0n099AtqEaKLOpjoYDne/5ttef26P4
         OFHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797024766; x=1797629566;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eX5TnB8L++A6aX0d7cI6xRgFUvx03wmIEfxyEypBVYs=;
        b=Ql/dq7aELHJ21o/+EY1iOkC7mwP8KxGJFKDI2me3sXVsEncA1ZHoBtYRbHEEiiOvUg
         HLfpA513xtJlcCv/R1IpckkolSLkVLQn687s/4EVAwfj2VtyjOkcwyfaTP+OS2WHojdi
         13rxo/krLupO3cauCiK6dFrgeuApnLSG6Nhy+nrrhjOJ8D680B9TI16xmZGz+nMtQphW
         HTghenHz72lkJXej3pjpzhO9DRcb31J0m5LcbnlTdRblGNXfiq5clRGCNBE2pKOGTKxf
         zxpyZYoUhbvO/qTW7cJW1G6I2eK+dxxYE0x9kliX0hTHEdOSXu/L688/z8W/quOn2ZCB
         o3Ig==
X-Gm-Message-State: APuU4Z+59R5tRBm8iPZP5m8P+wPs7okHGcp0O6ixQNav7pLULTzUnWi+
	W6wXDfcpcK7yR8Ft8plMRv+jX0ZEITG5d/SMS+Yj/6Qm5y/12oGNwQE0Mj+SGJ8D6Q4BSrv419l
	1gnT36J8uMt4H0B1oVceLqOSXTyfm7cdGf/xu
X-Gm-Gg: AZFdTZcW84asmXKJPz+/o2KxO+g4ts+c0O51tRQiOo5B7Eo5W/rVHZ9YZ8Ri9uVribw
	GowgxYtmBfLdD51Fp2+Ub1tliILPa67IyCCJvQZ2Tl27PJAWO/RZJtPJilSW+l3w9PpShG9fLB/
	9PHDhYV5sXb6MvlQ/xu1O2olFFo1eIhHRFC3v2PIegv5Ho7TQYpN5cuM0S4Z5FmGs2vgAZoHGYe
	D8Xg0y6TXiSpyGGB0PO70tR8/8Ibr7hKXTM/P4hYkic8/+JOpYlTxz3rvbiOePYsoQbQTcxaRnC
	TXfoJEznST3tdjT4gH5VKv0CBgCHrZpdxcoAlaCu0eh6x3sb+3qEK8cWX4PVLdkXibYKKOu0Cz6
	o3oNMIoHDFVYu3xnMXoT7NdHciUbk/ruUga6LvVP+aCmhx8hFgufziUIFcPSvn30TE2jxQHUVKr
	0Sj8ogOQRy21D0XaDxBtUBgl2Bs4Q9OeLtm2C6YLZ+42O3Uo81MxyCofTjgwjsybkW2i5ILwjPa
	mMo7Ojiz9XiKOr7wmO7XJOJKKP+HVPI0DPNBEdz0+HN76phf5XNgy7qShjnqzJ16mcvXExyVCWn
	rF/Ee/3gxgH1vZtnNQ==
X-Received: by 2002:a05:7022:b150:10b0:1b5:b09c:c575 with SMTP id
 a92af1059eb24-1b62165ae19mr74788c88.10.1797024766204; Fri, 11 Dec 2026
 13:32:46 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "Colin 't Hart" <colinthart@gmail.com>
Date: Fri, 11 Dec 2026 22:32:34 +0100
X-Gm-Features: Aa3M54op3Bnmsp8h2_AHRXSM3uecm6CAS5b3y49P347orFzjeNk0KXvmjrXWZFE
Message-ID: <CAMon-aSJKq--_0YtT3+ahOfcoLXzeqgZrdPL4VKq6Gk0a8qHoQ@mail.gmail.com>
Subject: RTL8761BU: fw 0xdfc6d922 drops BLE mouse (LL Response Timeout),
 0x09a98a6b stable
To: linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

The current rtl8761bu_fw.bin in linux-firmware makes a BLE mouse
disconnect every 1-4 minutes. Going back to older firmware fixes it.

- Adapter: TP-Link UB500, USB 2357:0604, RTL8761BU (lmp_subver 8761)
- Device: Logitech M585/M590 (BLE HID)
- Bad: fw 0xdfc6d922 (rtl8761bu_fw.bin, linux-firmware 20261124)
- Good: fw 0xdfc6d922 replaced with 0x09a98a6b, zero disconnects
- Symptom: Disconnect Complete, reason 0x22 (LL Response Timeout),
then a clean reconnect after ~3 s
- Ruled out: USB 3 interference (moved to a USB 2.0-only port, tried
both rear and front ports), connection parameters (Latency=44,
Timeout=216)
- Environment: kernel 7.3.8 (Proxmox), BlueZ 5.82

btmon extract:

> HCI Event: Disconnect Complete (0x05) plen 4
        Reason: LMP Response Timeout / LL Response Timeout (0x22)
@ MGMT Event: Device Disconnected (0x000c) plen 8
        Reason: Unspecified (0x00)
      LE Start Encryption (0x08|0x0019) ncmd 2
> HCI Event: Encryption Change (0x08) plen 4
        Encryption: Enabled with AES-CCM (0x01)

Thanks,

Colin
