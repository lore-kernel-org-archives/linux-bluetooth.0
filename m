Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721728;
	b=QIXseGOfBG54vOWXbsw2kX1DU0pYRSuZIjipYFz1GMlI8BYkjuwAj9zd+cnBRIf6B+HQ
	 rp6ES8cfu4gHVYsZUsyrxxLqV4uR2sVeGOYLmllYxJiYxR50AszOSJiYK66fComYsM1v9
	 fYP2kKJWynULNicDoGTNr0nZ9bue8aC6Y9q3l3anH2vpD7Q3NbpxoAzpXVz7IIrmLwaGt
	 zZhSudwuNwlb+wHgdUyXZhP50FttZ5vHo3Sb7C4bgj3ovrqNl9b1U2XSOAcvxYoj4DQc/
	 NUZkiOtvUbkIBAnE4F46/4Ch2JUVajRKuHSKbZVFJXTBw6C/pwyiJuc0MVJ8JIn+FVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 Content-Transfer-Encoding:From:Mime-Version:Subject:Message-Id:Date:
	 To:Cc:X-Mailer;
	bh=HFu1a/faZYBSyNqsojM6gQArAAtcDBo6wmBL012rG3c=;
	b=bsPuaQLDec7i5ITwdp9f4rkkR52b8vFQj7PMPCQZILWfC+xD97QoRt4VLMfsf6qO9NGt
	 nbnJU+P9D/09zKLHIEd3giAfkqfr9VVsOOx8uQX3C4M3d958AfkArus5rPNFQPI8ejqYO
	 CV5333GRgzgkww4e+kA1Plv4+rJtmY2poCyBUGnWes+H/ogg+mhW6fFHLtiyyS9x/tbLq
	 WkByD7prq4t3rNIYk0CaN2sEvep9RqHs5aoJTw9bAszfVTC3goKZHjsyJ1iDtZIjWQzjJ
	 zttU09slRq0SBQ/5wJjPLoJYMei2kC4/h8hqqVCaKST8VfX6bwHyxvYTal630p84KcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NYvWeui5;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4EBA606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 09:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4EBA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NYvWeui5
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso41458155e9.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 01:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721726; x=1797326526; darn=vger.kernel.org;
        h=cc:to:date:message-id:subject:mime-version:from
         :content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HFu1a/faZYBSyNqsojM6gQArAAtcDBo6wmBL012rG3c=;
        b=NYvWeui5E/0/dTmPR0ibP1HZ25pjk4pGOm824GwOqqeXUa8b4lKP1xmAVqvLXvsdwE
         r7wvQwgbmbuiJgNn7cPKHzdQPe0w0+DlVfYtQ54dT67Pe6tG+kaX/8lXShRDfVaoFwEN
         fPjYDoNSyKyIGmxDNByYq3Fq4SkzqVtwdEkc0JBs92vXelz0F/8komY8+492xeeTjznM
         xiTEUB7bZoxfVuWMD2CAlRWSfeiJliKprLwEEIN2G72SJ6MM56+z3JV6J+b/0FR6mCnV
         CZuCgbidZFhvqujBHRqNgal0W7kobNuwiSQ3FPmFrOqCdLBX6dZotG2KfIuPNDHX/M6h
         fgJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721726; x=1797326526;
        h=cc:to:date:message-id:subject:mime-version:from
         :content-transfer-encoding:content-type:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HFu1a/faZYBSyNqsojM6gQArAAtcDBo6wmBL012rG3c=;
        b=V88EW0R6+e0wKfl6Q8RPXRIARdXk9cKCMZp4cVG5enaEiKgNPZtxziEyGroF9AYlzF
         fAhWGSayHMaQsdVk80lUPGFDH1QF8LqDc7M7bo4eU79uD9VyXg4J/oTdn8sLEtlnX+IX
         A9UxhzenGqesDUDedX7sth2rxPb5zIuoPm4eqPpu3gCtAHFxKCR+2LPsJ4yMCxbdLQa5
         70KnQuxxspSftm8ynfB/z5g6ShyrDvYrHt7tG7XKMBTvvJGgWvF9dMtqGjrnkEwk58p/
         8Q0ideGKuzf/jiTRwnH0DospvKWWaZm305IlDfo74IcDTc877U2QYDbfQIeXSI7xnYMU
         4FsQ==
X-Gm-Message-State: APuU4Z9/o3Txa+tQoAGv4YxTwHufqnPyBJ8pn7pGVcnSseMI8hjoKHmP
	5pmKTi7N/Kwmq2PyPNSQ53o0i3lPoLb6oeAEacaL3lX3ClvFGKUCMw2i99PFo9B1
X-Gm-Gg: AZFdTZd5eApqbM4Ev/OPDBnRo5FbWwKfGmynV+PvDxVtd0RvyRId0l69c4/SDbsgjaa
	SNRDUwAiwWhwGWN3pVeVwV8ZmmRMRaziYFNG/nPaFoyJ32XcMkVN4zJMxgSAq1PIlJQvgViEooI
	Ait9blQyYBogZbPKlhY7hijMBgL8nV46csg7mG+4Zz/eOSMfFhS49Sgn40TMnRIM363BLqzOOh0
	JWXgZ8XVfqfHFk//JtKEBDqQBCERC61Z3+lMGkjH4wyrx4dh+g6CYVH2m4ZlHs/LikOcxm3o26A
	3RSJxomutCm527sGqzyJ8Q61/kLLT+rVP6FpcFCdyVYo/W6NfICPaCsIug1jpC7RB/3YayWzCF/
	xiawz8AjrQWtZRhEOmm141M1ARZursB4dtz6H9ga6uyR5gJ5JQuIBxAap8tHpdqbkCxSmchWCgH
	EJiW/IygNOjs2ebb2a2q+ay5n+oW6aZttBoO/zVcKykHScx8pikyUgq3YgxqlBs4tYmBAOnyBTd
	HaJNUEMCAlxlpdPivp8qr+jj9H9kPlOWnnbHRyFTHisVmBxsjeOfuQ4JySg0ultWHGlZgMW86dN
	dpTkjMyJb/TtbBxWal03ej8ZmIuO2vA9c2U+guylyiIyTPJ7pBzntXDoJ7rfU+F2bHKlAIakKbh
	Z
X-Received: by 2002:a05:600c:1f94:b0:4bb:5d39:95fa with SMTP id 5b1f17b1804b1-4bbeb8c9d32mr264974405e9.12.1796721725959;
        Tue, 08 Dec 2026 01:22:05 -0800 (PST)
Received: from smtpclient.apple ([87.74.73.69])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bf478bsm55771495e9.11.2026.12.08.01.22.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:22:05 -0800 (PST)
Content-Type: multipart/mixed; boundary=Apple-Mail-23259308-A0A1-44B9-89ED-06F9B7325A20
Content-Transfer-Encoding: 7bit
From: Zak Brighton Knight <zakbrightonknight@gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: btusb: suspend during the Intel 8265 firmware load blocks the next resume for 24 s
Message-Id: <B20CFB39-BBBA-41A1-9C54-6BB5FC270D29@gmail.com>
Date: Tue, 8 Dec 2026 09:21:54 +0000
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org, luiz.dentz@gmail.com
X-Mailer: iPhone Mail (24B156)


--Apple-Mail-23259308-A0A1-44B9-89ED-06F9B7325A20
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable

=EF=BB=BF
Hey,

On a Lenovo Yoga 720-13IKB with an Intel 8265 (8087:0a2b,
intel/ibt-12-16.sfi), a resume blocks for 24 s if the suspend before it
started while btintel was still loading the firmware. It happens on
mainline 7.4-rc6 and on Ubuntu's 7.0 kernel (22 s there).

The controller loses power in S3. After every resume the USB core
reset-resumes it, btusb is unbound and bound again, and btintel loads
the firmware again. That takes about 1.6 s here. If the next suspend
starts during that load, the resume after it looks like this on
7.4-rc6:

[ 921.491136] usb 1-7: reset full-speed USB device number 4 using xhci_hcd
[ 922.684057] Bluetooth: hci0: command 0xfc09 tx timeout
[ 922.684063] Bluetooth: hci0: Resetting usb device.
[ 922.684101] Bluetooth: hci0: Failed to send firmware data (-110)
[ 924.731825] Bluetooth: hci0: Failed to send Intel get rom debug info comma=
nd (-110)
[ 935.035985] Bluetooth: hci0: FW download error recovery failed (-110)
[ 945.275964] hci0: Reading supported features failed (-110)
[ 945.276328] PM: resume of devices complete after 24262.955 msecs

Then btusb binds again and the firmware loads normally.

=46rom the timestamps and the btusb debug lines, I think this is what
happens. btusb has no reset_resume callback. So usb_resume() unbinds
it, and btusb_disconnect() runs inside the device resume. Then
hci_unregister_dev() disables cmd_work and waits for power_on. That
work is still running the interrupted firmware load. With cmd_work
disabled no command goes out. So after the tx timeout (2 s) each
command runs into its full timeout: the ROM debug read (2 s, new since
7.0), the Intel reset to retry the load (10 s) and reading the debug
features (10 s). The whole system resume waits for all of it.

Two suspends in a row reproduce it:

rtcwake -m mem -s 20; rtcwake -m mem -s 20

On 7.4-rc6 both pairs I ran hung, for 24263 and 24053 ms. The second
suspend started 0.11 s after "Found device firmware". On 7.0 both quick
re-sleeps hung, for 22239 and 22118 ms. An ordinary resume takes 0.6 s.

systemd's suspend-then-hibernate runs into this. It wakes up for a
battery reading and suspends again straight away. Unloading btusb while
the firmware is loading blocks too, for 10 to 22 s.

The 7.4-rc6 log is attached with kernel timestamps, pm_debug_messages
and btusb/btintel dynamic debug, minus the URB debug lines. The 7.0 log
is attached too.

I think there are two ways to fix it. The suspend
could wait for the firmware load to finish. Or the unbind could stop
the load instead of letting each command time out. Which would you
prefer? I'm happy to test patches or submit a suggested one if you'd prefer.=


Thanks,
Zak

--Apple-Mail-23259308-A0A1-44B9-89ED-06F9B7325A20
Content-Type: text/plain;
	name=yoga-7.4-rc6-kernel-log-08-53.txt;
	x-apple-part-url=1DFE14C2-907F-4922-A963-820DD5C3AD70
Content-Disposition: attachment;
	filename=yoga-7.4-rc6-kernel-log-08-53.txt
Content-Transfer-Encoding: quoted-printable

# Yoga 720-13IKB, Linux 7.4.0-070400rc6-generic (Ubuntu mainline build), 8 D=
ec 2026, kernel timestamps.
# Two pairs of 'rtcwake -m mem -s 20; rtcwake -m mem -s 20' with pm_debug_me=
ssages and btusb/btintel dynamic debug.
# The 'hci0' and 'hci0 urb ... status ... count ...' debug lines are left ou=
t (about 8,700 of them), and so are the backtraces of an unrelated i915 warn=
ing on each resume.
[  919.209453] PM: suspend entry (deep)
[  919.213205] Filesystems sync: 0.003 seconds
[  919.330150] intf 000000009b563d6e
[  919.330156] intf 0000000075bb8ddb
[  919.363146] Freezing user space processes
[  919.364936] Freezing user space processes completed (elapsed 0.001 second=
s)
[  919.364940] OOM killer disabled.
[  919.364941] Freezing remaining freezable tasks
[  919.365934] Freezing remaining freezable tasks completed (elapsed 0.000 s=
econds)
[  919.365975] printk: Suspending console(s) (use no_console_suspend to debu=
g)
[  919.378549] GFP mask restricted
[  919.379733] intf 0000000075bb8ddb
[  919.379976] intf 000000009b563d6e
[  919.392727] wlp63s0: deauthenticating from e2:b9:e5:6b:fc:dd by local cho=
ice (Reason: 3=3DDEAUTH_LEAVING)
[  919.673951] PM: suspend of devices complete after 295.399 msecs
[  919.673955] PM: start suspend of devices complete after 307.968 msecs
[  919.675417] PM: late suspend of devices complete after 1.459 msecs
[  919.687458] ACPI: EC: interrupt blocked
[  919.709099] PM: noirq suspend of devices complete after 33.514 msecs
[  919.709102] ACPI: PM: Preparing to enter system sleep state S3
[  919.709380] ACPI: EC: EC stopped
[  919.709380] ACPI: EC: event blocked
[  919.709381] ACPI: PM: Saving platform NVS memory
[  919.709620] Disabling non-boot CPUs ...
[  919.711354] smpboot: CPU 7 is now offline
[  919.713503] smpboot: CPU 6 is now offline
[  919.715592] smpboot: CPU 5 is now offline
[  919.718020] smpboot: CPU 4 is now offline
[  919.720235] smpboot: CPU 3 is now offline
[  919.722415] smpboot: CPU 2 is now offline
[  919.724459] smpboot: CPU 1 is now offline
[  919.725130] Checking wakeup interrupts
[  919.725133] Calling kvm_suspend+0x0/0x40 [kvm]
[  919.725192] Calling intel_epb_save+0x0/0x40
[  919.725195] Calling mce_syscore_suspend+0x0/0x40
[  919.725197] Calling ledtrig_cpu_syscore_suspend+0x0/0x30
[  919.725200] Calling timekeeping_syscore_suspend+0x0/0x20
[  919.725334] Calling irq_gc_suspend+0x0/0x80
[  919.725336] Calling ioapic_suspend+0x0/0x20
[  919.726534] Calling i8259A_suspend+0x0/0x40
[  919.726546] Calling iommu_suspend+0x0/0x140
[  919.726557] Calling fw_suspend+0x0/0x20
[  919.726558] Calling acpi_save_bm_rld+0x0/0x30
[  919.726570] Calling lapic_suspend+0x0/0x30
[  919.728268] ACPI: PM: Low-level resume complete
[  919.728314] ACPI: EC: EC started
[  919.728315] ACPI: PM: Restoring platform NVS memory
[  919.728530] Calling init_counter_refs+0x0/0x60
[  919.728536] Calling lapic_resume+0x0/0x2d0
[  919.728578] Calling acpi_restore_bm_rld+0x0/0x70
[  919.728583] Calling irqrouter_resume+0x0/0xb0
[  919.728586] Calling iommu_resume+0x0/0x180
[  919.728606] Calling i8259A_resume+0x0/0x40
[  919.728774] Calling ioapic_resume+0x0/0x160
[  919.729018] Calling irq_gc_resume+0x0/0x80
[  919.729020] Calling irq_pm_syscore_resume+0x0/0x20
[  919.729095] Calling timekeeping_syscore_resume+0x0/0x20
[  919.729231] Timekeeping suspended for 19.617 seconds
[  919.729249] Calling ledtrig_cpu_syscore_resume+0x0/0x20
[  919.729253] Calling mce_syscore_resume+0x0/0x70
[  919.729274] Calling intel_epb_restore+0x0/0xa0
[  919.729277] Calling microcode_bsp_syscore_resume+0x0/0x20
[  919.729281] Calling kvm_resume+0x0/0x50 [kvm]
[  919.729363] PM: Triggering wakeup from IRQ 80
[  919.729366] Enabling non-boot CPUs ...
[  919.729393] smpboot: Booting Node 0 Processor 1 APIC 0x2
[  919.732960] CPU1 is up
[  919.732975] smpboot: Booting Node 0 Processor 2 APIC 0x4
[  919.736231] CPU2 is up
[  919.736244] smpboot: Booting Node 0 Processor 3 APIC 0x6
[  919.739262] CPU3 is up
[  919.739274] smpboot: Booting Node 0 Processor 4 APIC 0x1
[  919.740308] CPU4 is up
[  919.740325] smpboot: Booting Node 0 Processor 5 APIC 0x3
[  919.741231] CPU5 is up
[  919.741247] smpboot: Booting Node 0 Processor 6 APIC 0x5
[  919.742194] CPU6 is up
[  919.742209] smpboot: Booting Node 0 Processor 7 APIC 0x7
[  919.743187] CPU7 is up
[  919.746983] ACPI: PM: Waking up from system sleep state S3
[  919.752307] pcieport 0000:00:1c.0: Intel SPT PCH root port ACS workaround=
 enabled
[  919.752329] pcieport 0000:00:1c.2: Intel SPT PCH root port ACS workaround=
 enabled
[  919.752393] pcieport 0000:00:1c.5: Intel SPT PCH root port ACS workaround=
 enabled
[  919.752414] pcieport 0000:00:1d.0: Intel SPT PCH root port ACS workaround=
 enabled
[  919.752432] ACPI: EC: interrupt unblocked
[  919.771157] PM: noirq resume of devices complete after 19.350 msecs
[  919.771307] (i915 WARNING at intel_cdclk.c:1022 skl_dpll0_update on resum=
e, unrelated: backtrace left out)
[  919.774447] PM: early resume of devices complete after 3.211 msecs
[  919.775386] ACPI: EC: event unblocked
[  919.777696] i915 0000:00:02.0: vgaarb: VGA decodes changed: olddecodes=3D=
io,decodes=3Dio:owns=3Dio+mem
[  919.791399] nvme nvme0: 8/0/0 default/read/poll queues
[  920.018956] usb 1-5: reset high-speed USB device number 2 using xhci_hcd
[  920.256258] usb 1-7: reset full-speed USB device number 4 using xhci_hcd
[  920.383329] intf 000000009b563d6e
[  920.383759] intf 0000000075bb8ddb
[  920.384024] PM: resume of devices complete after 609.575 msecs
[  920.384060] GFP mask restored
[  920.384589] OOM killer enabled.
[  920.384590] Restarting tasks: Starting
[  920.384925] usb 1-6: USB disconnect, device number 3
[  920.385866] mei_hdcp 0000:00:16.0-b638ab7e-94e2-4ea2-a552-d1c54b627f04: b=
ound 0000:00:02.0 (ops i915_hdcp_ops [i915])
[  920.387169] Restarting tasks: Done
[  920.387180] efivarfs: resyncing variable state
[  920.390349] intf 000000009b563d6e id 0000000098d1670a
[  920.390358] Looking for Alt no :1
[  920.392285] hci0: Read the legacy Intel version information
[  920.392289] Bluetooth: hci0: Bootloader revision 0.0 build 26 week 38 201=
5
[  920.393297] Bluetooth: hci0: Device revision is 16
[  920.393301] Bluetooth: hci0: Secure boot is enabled
[  920.393303] Bluetooth: hci0: OTP lock is enabled
[  920.393305] Bluetooth: hci0: API lock is enabled
[  920.393306] Bluetooth: hci0: Debug lock is disabled
[  920.393308] Bluetooth: hci0: Minimum firmware build 1 week 10 2014
[  920.406854] Bluetooth: hci0: Found device firmware: intel/ibt-12-16.sfi
[  920.478366] efivarfs: finished resyncing variable state
[  920.478388] random: crng reseeded on system resumption
[  920.479293] PM: suspend exit
[  920.503725] usb 1-6: new full-speed USB device number 5 using xhci_hcd
[  920.519646] PM: suspend entry (deep)
[  920.527026] Filesystems sync: 0.007 seconds
[  920.529091] Freezing user space processes
[  920.531529] Freezing user space processes completed (elapsed 0.002 second=
s)
[  920.531532] OOM killer disabled.
[  920.531533] Freezing remaining freezable tasks
[  920.627726] usb 1-6: New USB device found: idVendor=3D06cb, idProduct=3D0=
081, bcdDevice=3D1.64
[  920.628315] usb 1-6: New USB device strings: Mfr=3D0, Product=3D0, Serial=
Number=3D1
[  920.628317] usb 1-6: SerialNumber: 6152a8071426
[  920.635999] Freezing remaining freezable tasks completed (elapsed 0.104 s=
econds)
[  920.636036] printk: Suspending console(s) (use no_console_suspend to debu=
g)
[  920.636392] GFP mask restricted
[  920.636825] intf 0000000075bb8ddb
[  920.637219] intf 000000009b563d6e
[  920.920980] PM: suspend of devices complete after 284.586 msecs
[  920.920984] PM: start suspend of devices complete after 284.867 msecs
[  920.922414] PM: late suspend of devices complete after 1.428 msecs
[  920.934172] ACPI: EC: interrupt blocked
[  920.957140] PM: noirq suspend of devices complete after 34.557 msecs
[  920.957143] ACPI: PM: Preparing to enter system sleep state S3
[  920.957455] ACPI: EC: event blocked
[  920.957456] ACPI: EC: EC stopped
[  920.957457] ACPI: PM: Saving platform NVS memory
[  920.957724] Disabling non-boot CPUs ...
[  920.959198] smpboot: CPU 7 is now offline
[  920.961242] smpboot: CPU 6 is now offline
[  920.963287] smpboot: CPU 5 is now offline
[  920.965318] smpboot: CPU 4 is now offline
[  920.967066] smpboot: CPU 3 is now offline
[  920.968737] smpboot: CPU 2 is now offline
[  920.970494] smpboot: CPU 1 is now offline
[  920.970948] Checking wakeup interrupts
[  920.970950] Calling kvm_suspend+0x0/0x40 [kvm]
[  920.971009] Calling intel_epb_save+0x0/0x40
[  920.971013] Calling mce_syscore_suspend+0x0/0x40
[  920.971014] Calling ledtrig_cpu_syscore_suspend+0x0/0x30
[  920.971017] Calling timekeeping_syscore_suspend+0x0/0x20
[  920.971152] Calling irq_gc_suspend+0x0/0x80
[  920.971154] Calling ioapic_suspend+0x0/0x20
[  920.972352] Calling i8259A_suspend+0x0/0x40
[  920.972364] Calling iommu_suspend+0x0/0x140
[  920.972375] Calling fw_suspend+0x0/0x20
[  920.972377] Calling acpi_save_bm_rld+0x0/0x30
[  920.972388] Calling lapic_suspend+0x0/0x30
[  920.974085] ACPI: PM: Low-level resume complete
[  920.974131] ACPI: EC: EC started
[  920.974131] ACPI: PM: Restoring platform NVS memory
[  920.974347] Calling init_counter_refs+0x0/0x60
[  920.974353] Calling lapic_resume+0x0/0x2d0
[  920.974396] Calling acpi_restore_bm_rld+0x0/0x70
[  920.974400] Calling irqrouter_resume+0x0/0xb0
[  920.974404] Calling iommu_resume+0x0/0x180
[  920.974424] Calling i8259A_resume+0x0/0x40
[  920.974591] Calling ioapic_resume+0x0/0x160
[  920.974834] Calling irq_gc_resume+0x0/0x80
[  920.974836] Calling irq_pm_syscore_resume+0x0/0x20
[  920.974912] Calling timekeeping_syscore_resume+0x0/0x20
[  920.975048] Timekeeping suspended for 20.758 seconds
[  920.975064] Calling ledtrig_cpu_syscore_resume+0x0/0x20
[  920.975068] Calling mce_syscore_resume+0x0/0x70
[  920.975088] Calling intel_epb_restore+0x0/0xa0
[  920.975092] Calling microcode_bsp_syscore_resume+0x0/0x20
[  920.975096] Calling kvm_resume+0x0/0x50 [kvm]
[  920.975179] PM: Triggering wakeup from IRQ 80
[  920.975181] Enabling non-boot CPUs ...
[  920.975208] smpboot: Booting Node 0 Processor 1 APIC 0x2
[  920.979343] CPU1 is up
[  920.979358] smpboot: Booting Node 0 Processor 2 APIC 0x4
[  920.982157] CPU2 is up
[  920.982170] smpboot: Booting Node 0 Processor 3 APIC 0x6
[  920.985181] CPU3 is up
[  920.985193] smpboot: Booting Node 0 Processor 4 APIC 0x1
[  920.986239] CPU4 is up
[  920.986255] smpboot: Booting Node 0 Processor 5 APIC 0x3
[  920.987163] CPU5 is up
[  920.987176] smpboot: Booting Node 0 Processor 6 APIC 0x5
[  920.988133] CPU6 is up
[  920.988146] smpboot: Booting Node 0 Processor 7 APIC 0x7
[  920.989142] CPU7 is up
[  920.992959] ACPI: PM: Waking up from system sleep state S3
[  920.996950] pcieport 0000:00:1c.0: Intel SPT PCH root port ACS workaround=
 enabled
[  920.996985] pcieport 0000:00:1c.2: Intel SPT PCH root port ACS workaround=
 enabled
[  920.997062] ACPI: EC: interrupt unblocked
[  920.997142] pcieport 0000:00:1c.5: Intel SPT PCH root port ACS workaround=
 enabled
[  920.997263] pcieport 0000:00:1d.0: Intel SPT PCH root port ACS workaround=
 enabled
[  921.010294] PM: noirq resume of devices complete after 13.891 msecs
[  921.010444] (i915 WARNING at intel_cdclk.c:1022 skl_dpll0_update on resum=
e, unrelated: backtrace left out)
[  921.013446] PM: early resume of devices complete after 3.063 msecs
[  921.014950] ACPI: EC: event unblocked
[  921.016312] i915 0000:00:02.0: vgaarb: VGA decodes changed: olddecodes=3D=
io,decodes=3Dio:owns=3Dio+mem
[  921.030352] nvme nvme0: 8/0/0 default/read/poll queues
[  921.254704] usb 1-5: reset high-speed USB device number 2 using xhci_hcd
[  921.491136] usb 1-7: reset full-speed USB device number 4 using xhci_hcd
[  921.617002] intf 000000009b563d6e
[  921.725910] usb 1-6: reset full-speed USB device number 5 using xhci_hcd
[  922.684057] Bluetooth: hci0: command 0xfc09 tx timeout
[  922.684063] Bluetooth: hci0: Resetting usb device.
[  922.684101] Bluetooth: hci0: Failed to send firmware data (-110)
[  924.731825] Bluetooth: hci0: Failed to send Intel get rom debug info comm=
and (-110)
[  935.035985] Bluetooth: hci0: FW download error recovery failed (-110)
[  945.275964] hci0: Reading supported features failed (-110)
[  945.275979] Bluetooth: hci0: HCI LE Coded PHY feature bit is set, but its=
 usage is not supported.
[  945.276217] intf 0000000075bb8ddb
[  945.276328] PM: resume of devices complete after 24262.955 msecs
[  945.276357] GFP mask restored
[  945.276892] OOM killer enabled.
[  945.276894] Restarting tasks: Starting
[  945.279074] mei_hdcp 0000:00:16.0-b638ab7e-94e2-4ea2-a552-d1c54b627f04: b=
ound 0000:00:02.0 (ops i915_hdcp_ops [i915])
[  945.280553] Restarting tasks: Done
[  945.280561] efivarfs: resyncing variable state
[  945.284079] intf 000000009b563d6e id 0000000098d1670a
[  945.284088] Looking for Alt no :1
[  945.286043] hci0: Read the legacy Intel version information
[  945.286047] Bluetooth: hci0: Bootloader revision 0.0 build 26 week 38 201=
5
[  945.286696] Bluetooth: hci0: Device revision is 16
[  945.286703] Bluetooth: hci0: Secure boot is enabled
[  945.286704] Bluetooth: hci0: OTP lock is enabled
[  945.286706] Bluetooth: hci0: API lock is enabled
[  945.286706] Bluetooth: hci0: Debug lock is disabled
[  945.286707] Bluetooth: hci0: Minimum firmware build 1 week 10 2014
[  945.289206] Bluetooth: hci0: Found device firmware: intel/ibt-12-16.sfi
[  945.417776] efivarfs: finished resyncing variable state
[  945.417800] random: crng reseeded on system resumption
[  945.418493] PM: suspend exit
[  946.908424] Bluetooth: hci0: Waiting for firmware download to complete
[  946.908458] Bluetooth: hci0: Firmware loaded in 1581300 usecs
[  946.908475] Bluetooth: hci0: Waiting for device to boot
[  946.920811] Bluetooth: hci0: Device booted in 12060 usecs
[  946.927629] Bluetooth: hci0: Found Intel DDC parameters: intel/ibt-12-16.=
ddc
[  946.930757] Bluetooth: hci0: Applying Intel DDC parameters completed
[  946.931715] Bluetooth: hci0: Firmware revision 0.1 build 19 week 44 2021
[  946.933761] hci0: Reading supported features failed (-16)
[  946.933767] Bluetooth: hci0: HCI LE Coded PHY feature bit is set, but its=
 usage is not supported.
[  946.959677] hci0 evt 3
[  946.985897] Bluetooth: MGMT ver 1.23
[  948.489305] wlp63s0: authenticate with e2:b9:e5:6b:fc:dd (local address=3D=
f8:34:41:99:db:4e)
[  948.490670] wlp63s0: send auth to e2:b9:e5:6b:fc:dd (try 1/3)
[  948.496567] wlp63s0: authenticated
[  948.498723] wlp63s0: associate with e2:b9:e5:6b:fc:dd (try 1/3)
[  948.499986] wlp63s0: RX AssocResp from e2:b9:e5:6b:fc:dd (capab=3D0x1011 s=
tatus=3D0 aid=3D5)
[  948.502461] wlp63s0: associated
[  948.511283] wlp63s0: Limiting TX power to 36 (36 - 0) dBm as advertised b=
y e2:b9:e5:6b:fc:dd
[  949.547534] intf 0000000075bb8ddb
[  949.547850] intf 000000009b563d6e
[ 1004.612395] PM: suspend entry (deep)
[ 1004.615911] Filesystems sync: 0.003 seconds
[ 1004.729096] intf 000000009b563d6e
[ 1004.729101] intf 0000000075bb8ddb
[ 1004.731954] Freezing user space processes
[ 1004.733325] Freezing user space processes completed (elapsed 0.001 second=
s)
[ 1004.733331] Freezing remaining freezable tasks
[ 1004.733331] OOM killer disabled.
[ 1004.734303] Freezing remaining freezable tasks completed (elapsed 0.000 s=
econds)
[ 1004.734343] printk: Suspending console(s) (use no_console_suspend to debu=
g)
[ 1004.745676] GFP mask restricted
[ 1004.746146] intf 0000000075bb8ddb
[ 1004.746174] wlp63s0: deauthenticating from e2:b9:e5:6b:fc:dd by local cho=
ice (Reason: 3=3DDEAUTH_LEAVING)
[ 1004.746553] intf 000000009b563d6e
[ 1005.046279] PM: suspend of devices complete after 300.599 msecs
[ 1005.046283] PM: start suspend of devices complete after 311.923 msecs
[ 1005.047478] PM: late suspend of devices complete after 1.192 msecs
[ 1005.059275] ACPI: EC: interrupt blocked
[ 1005.081911] PM: noirq suspend of devices complete after 34.266 msecs
[ 1005.081915] ACPI: PM: Preparing to enter system sleep state S3
[ 1005.082251] ACPI: EC: event blocked
[ 1005.082252] ACPI: EC: EC stopped
[ 1005.082253] ACPI: PM: Saving platform NVS memory
[ 1005.082490] Disabling non-boot CPUs ...
[ 1005.084212] smpboot: CPU 7 is now offline
[ 1005.086704] smpboot: CPU 6 is now offline
[ 1005.088732] smpboot: CPU 5 is now offline
[ 1005.091309] smpboot: CPU 4 is now offline
[ 1005.093343] smpboot: CPU 3 is now offline
[ 1005.095608] smpboot: CPU 2 is now offline
[ 1005.097533] smpboot: CPU 1 is now offline
[ 1005.098283] Checking wakeup interrupts
[ 1005.098285] Calling kvm_suspend+0x0/0x40 [kvm]
[ 1005.098345] Calling intel_epb_save+0x0/0x40
[ 1005.098348] Calling mce_syscore_suspend+0x0/0x40
[ 1005.098350] Calling ledtrig_cpu_syscore_suspend+0x0/0x30
[ 1005.098353] Calling timekeeping_syscore_suspend+0x0/0x20
[ 1005.098487] Calling irq_gc_suspend+0x0/0x80
[ 1005.098489] Calling ioapic_suspend+0x0/0x20
[ 1005.099687] Calling i8259A_suspend+0x0/0x40
[ 1005.099697] Calling iommu_suspend+0x0/0x140
[ 1005.099707] Calling fw_suspend+0x0/0x20
[ 1005.099709] Calling acpi_save_bm_rld+0x0/0x30
[ 1005.099720] Calling lapic_suspend+0x0/0x30
[ 1005.101417] ACPI: PM: Low-level resume complete
[ 1005.101463] ACPI: EC: EC started
[ 1005.101464] ACPI: PM: Restoring platform NVS memory
[ 1005.101680] Calling init_counter_refs+0x0/0x60
[ 1005.101686] Calling lapic_resume+0x0/0x2d0
[ 1005.101748] Calling acpi_restore_bm_rld+0x0/0x70
[ 1005.101753] Calling irqrouter_resume+0x0/0xb0
[ 1005.101756] Calling iommu_resume+0x0/0x180
[ 1005.101776] Calling i8259A_resume+0x0/0x40
[ 1005.101944] Calling ioapic_resume+0x0/0x160
[ 1005.102188] Calling irq_gc_resume+0x0/0x80
[ 1005.102190] Calling irq_pm_syscore_resume+0x0/0x20
[ 1005.102265] Calling timekeeping_syscore_resume+0x0/0x20
[ 1005.102402] Timekeeping suspended for 20.011 seconds
[ 1005.102418] Calling ledtrig_cpu_syscore_resume+0x0/0x20
[ 1005.102422] Calling mce_syscore_resume+0x0/0x70
[ 1005.102442] Calling intel_epb_restore+0x0/0xa0
[ 1005.102446] Calling microcode_bsp_syscore_resume+0x0/0x20
[ 1005.102449] Calling kvm_resume+0x0/0x50 [kvm]
[ 1005.102529] PM: Triggering wakeup from IRQ 80
[ 1005.102531] Enabling non-boot CPUs ...
[ 1005.102558] smpboot: Booting Node 0 Processor 1 APIC 0x2
[ 1005.106130] CPU1 is up
[ 1005.106146] smpboot: Booting Node 0 Processor 2 APIC 0x4
[ 1005.109516] CPU2 is up
[ 1005.109530] smpboot: Booting Node 0 Processor 3 APIC 0x6
[ 1005.112547] CPU3 is up
[ 1005.112560] smpboot: Booting Node 0 Processor 4 APIC 0x1
[ 1005.113585] CPU4 is up
[ 1005.113602] smpboot: Booting Node 0 Processor 5 APIC 0x3
[ 1005.114504] CPU5 is up
[ 1005.114521] smpboot: Booting Node 0 Processor 6 APIC 0x5
[ 1005.115467] CPU6 is up
[ 1005.115479] smpboot: Booting Node 0 Processor 7 APIC 0x7
[ 1005.116457] CPU7 is up
[ 1005.120243] ACPI: PM: Waking up from system sleep state S3
[ 1005.124173] ACPI: EC: interrupt unblocked
[ 1005.124430] pcieport 0000:00:1c.0: Intel SPT PCH root port ACS workaround=
 enabled
[ 1005.124616] pcieport 0000:00:1c.2: Intel SPT PCH root port ACS workaround=
 enabled
[ 1005.124632] pcieport 0000:00:1c.5: Intel SPT PCH root port ACS workaround=
 enabled
[ 1005.124638] pcieport 0000:00:1d.0: Intel SPT PCH root port ACS workaround=
 enabled
[ 1005.139066] PM: noirq resume of devices complete after 15.369 msecs
[ 1005.139233] (i915 WARNING at intel_cdclk.c:1022 skl_dpll0_update on resum=
e, unrelated: backtrace left out)
[ 1005.142128] PM: early resume of devices complete after 2.983 msecs
[ 1005.143849] ACPI: EC: event unblocked
[ 1005.144556] i915 0000:00:02.0: vgaarb: VGA decodes changed: olddecodes=3D=
io,decodes=3Dio:owns=3Dio+mem
[ 1005.158009] nvme nvme0: 8/0/0 default/read/poll queues
[ 1005.385291] usb 1-5: reset high-speed USB device number 2 using xhci_hcd
[ 1005.413988] workqueue: i915_hpd_poll_init_work [i915] hogged CPU for >133=
33us 4 times, consider switching to WQ_UNBOUND
[ 1005.622511] usb 1-7: reset full-speed USB device number 4 using xhci_hcd
[ 1005.748979] intf 000000009b563d6e
[ 1005.749421] intf 0000000075bb8ddb
[ 1005.749535] PM: resume of devices complete after 607.405 msecs
[ 1005.749543] GFP mask restored
[ 1005.750349] OOM killer enabled.
[ 1005.750352] Restarting tasks: Starting
[ 1005.750375] usb 1-6: USB disconnect, device number 5
[ 1005.751396] mei_hdcp 0000:00:16.0-b638ab7e-94e2-4ea2-a552-d1c54b627f04: b=
ound 0000:00:02.0 (ops i915_hdcp_ops [i915])
[ 1005.753232] Restarting tasks: Done
[ 1005.753242] efivarfs: resyncing variable state
[ 1005.756996] intf 000000009b563d6e id 0000000098d1670a
[ 1005.757005] Looking for Alt no :1
[ 1005.758116] hci0: Read the legacy Intel version information
[ 1005.758120] Bluetooth: hci0: Bootloader revision 0.0 build 26 week 38 201=
5
[ 1005.759006] Bluetooth: hci0: Device revision is 16
[ 1005.759010] Bluetooth: hci0: Secure boot is enabled
[ 1005.759012] Bluetooth: hci0: OTP lock is enabled
[ 1005.759014] Bluetooth: hci0: API lock is enabled
[ 1005.759015] Bluetooth: hci0: Debug lock is disabled
[ 1005.759016] Bluetooth: hci0: Minimum firmware build 1 week 10 2014
[ 1005.764923] Bluetooth: hci0: Found device firmware: intel/ibt-12-16.sfi
[ 1005.834697] efivarfs: finished resyncing variable state
[ 1005.834725] random: crng reseeded on system resumption
[ 1005.835616] PM: suspend exit
[ 1005.865996] usb 1-6: new full-speed USB device number 6 using xhci_hcd
[ 1005.871515] PM: suspend entry (deep)
[ 1005.876204] Filesystems sync: 0.004 seconds
[ 1005.878476] Freezing user space processes
[ 1005.880098] Freezing user space processes completed (elapsed 0.001 second=
s)
[ 1005.880102] OOM killer disabled.
[ 1005.880103] Freezing remaining freezable tasks
[ 1005.989931] usb 1-6: New USB device found: idVendor=3D06cb, idProduct=3D0=
081, bcdDevice=3D1.64
[ 1005.990732] usb 1-6: New USB device strings: Mfr=3D0, Product=3D0, Serial=
Number=3D1
[ 1005.990735] usb 1-6: SerialNumber: 6152a8071426
[ 1005.992844] Freezing remaining freezable tasks completed (elapsed 0.112 s=
econds)
[ 1005.992884] printk: Suspending console(s) (use no_console_suspend to debu=
g)
[ 1005.998317] GFP mask restricted
[ 1005.998666] intf 0000000075bb8ddb
[ 1005.999070] intf 000000009b563d6e
[ 1006.287216] PM: suspend of devices complete after 288.898 msecs
[ 1006.287220] PM: start suspend of devices complete after 294.319 msecs
[ 1006.288603] PM: late suspend of devices complete after 1.380 msecs
[ 1006.300378] ACPI: EC: interrupt blocked
[ 1006.323163] PM: noirq suspend of devices complete after 34.397 msecs
[ 1006.323166] ACPI: PM: Preparing to enter system sleep state S3
[ 1006.323475] ACPI: EC: EC stopped
[ 1006.323475] ACPI: EC: event blocked
[ 1006.323476] ACPI: PM: Saving platform NVS memory
[ 1006.323718] Disabling non-boot CPUs ...
[ 1006.325194] smpboot: CPU 7 is now offline
[ 1006.327274] smpboot: CPU 6 is now offline
[ 1006.329028] smpboot: CPU 5 is now offline
[ 1006.331009] smpboot: CPU 4 is now offline
[ 1006.332713] smpboot: CPU 3 is now offline
[ 1006.334459] smpboot: CPU 2 is now offline
[ 1006.336279] smpboot: CPU 1 is now offline
[ 1006.336649] Checking wakeup interrupts
[ 1006.336652] Calling kvm_suspend+0x0/0x40 [kvm]
[ 1006.336712] Calling intel_epb_save+0x0/0x40
[ 1006.336715] Calling mce_syscore_suspend+0x0/0x40
[ 1006.336717] Calling ledtrig_cpu_syscore_suspend+0x0/0x30
[ 1006.336720] Calling timekeeping_syscore_suspend+0x0/0x20
[ 1006.336855] Calling irq_gc_suspend+0x0/0x80
[ 1006.336857] Calling ioapic_suspend+0x0/0x20
[ 1006.338055] Calling i8259A_suspend+0x0/0x40
[ 1006.338067] Calling iommu_suspend+0x0/0x140
[ 1006.338078] Calling fw_suspend+0x0/0x20
[ 1006.338080] Calling acpi_save_bm_rld+0x0/0x30
[ 1006.338092] Calling lapic_suspend+0x0/0x30
[ 1006.339790] ACPI: PM: Low-level resume complete
[ 1006.339836] ACPI: EC: EC started
[ 1006.339837] ACPI: PM: Restoring platform NVS memory
[ 1006.340053] Calling init_counter_refs+0x0/0x60
[ 1006.340059] Calling lapic_resume+0x0/0x2d0
[ 1006.340101] Calling acpi_restore_bm_rld+0x0/0x70
[ 1006.340106] Calling irqrouter_resume+0x0/0xb0
[ 1006.340110] Calling iommu_resume+0x0/0x180
[ 1006.340130] Calling i8259A_resume+0x0/0x40
[ 1006.340298] Calling ioapic_resume+0x0/0x160
[ 1006.340542] Calling irq_gc_resume+0x0/0x80
[ 1006.340544] Calling irq_pm_syscore_resume+0x0/0x20
[ 1006.340618] Calling timekeeping_syscore_resume+0x0/0x20
[ 1006.340755] Timekeeping suspended for 20.765 seconds
[ 1006.340771] Calling ledtrig_cpu_syscore_resume+0x0/0x20
[ 1006.340775] Calling mce_syscore_resume+0x0/0x70
[ 1006.340795] Calling intel_epb_restore+0x0/0xa0
[ 1006.340799] Calling microcode_bsp_syscore_resume+0x0/0x20
[ 1006.340803] Calling kvm_resume+0x0/0x50 [kvm]
[ 1006.340890] PM: Triggering wakeup from IRQ 80
[ 1006.340964] Enabling non-boot CPUs ...
[ 1006.340992] smpboot: Booting Node 0 Processor 1 APIC 0x2
[ 1006.344583] CPU1 is up
[ 1006.344598] smpboot: Booting Node 0 Processor 2 APIC 0x4
[ 1006.347424] CPU2 is up
[ 1006.347438] smpboot: Booting Node 0 Processor 3 APIC 0x6
[ 1006.350454] CPU3 is up
[ 1006.350466] smpboot: Booting Node 0 Processor 4 APIC 0x1
[ 1006.351513] CPU4 is up
[ 1006.351531] smpboot: Booting Node 0 Processor 5 APIC 0x3
[ 1006.352426] CPU5 is up
[ 1006.352443] smpboot: Booting Node 0 Processor 6 APIC 0x5
[ 1006.353411] CPU6 is up
[ 1006.353423] smpboot: Booting Node 0 Processor 7 APIC 0x7
[ 1006.354398] CPU7 is up
[ 1006.358149] ACPI: PM: Waking up from system sleep state S3
[ 1006.362076] pcieport 0000:00:1c.0: Intel SPT PCH root port ACS workaround=
 enabled
[ 1006.362139] pcieport 0000:00:1c.2: Intel SPT PCH root port ACS workaround=
 enabled
[ 1006.362239] ACPI: EC: interrupt unblocked
[ 1006.362323] pcieport 0000:00:1c.5: Intel SPT PCH root port ACS workaround=
 enabled
[ 1006.362356] pcieport 0000:00:1d.0: Intel SPT PCH root port ACS workaround=
 enabled
[ 1006.378748] PM: noirq resume of devices complete after 17.133 msecs
[ 1006.378915] (i915 WARNING at intel_cdclk.c:1022 skl_dpll0_update on resum=
e, unrelated: backtrace left out)
[ 1006.381877] PM: early resume of devices complete after 3.049 msecs
[ 1006.383761] ACPI: EC: event unblocked
[ 1006.384289] i915 0000:00:02.0: vgaarb: VGA decodes changed: olddecodes=3D=
io,decodes=3Dio:owns=3Dio+mem
[ 1006.400770] nvme nvme0: 8/0/0 default/read/poll queues
[ 1006.621027] usb 1-6: reset full-speed USB device number 6 using xhci_hcd
[ 1006.654884] workqueue: i915_hpd_poll_init_work [i915] hogged CPU for >133=
33us 5 times, consider switching to WQ_UNBOUND
[ 1006.856409] usb 1-5: reset high-speed USB device number 2 using xhci_hcd
[ 1007.093461] usb 1-7: reset full-speed USB device number 4 using xhci_hcd
[ 1007.220655] intf 000000009b563d6e
[ 1008.034335] Bluetooth: hci0: command 0xfc09 tx timeout
[ 1008.034341] Bluetooth: hci0: Resetting usb device.
[ 1008.034387] Bluetooth: hci0: Failed to send firmware data (-110)
[ 1010.082292] Bluetooth: hci0: Failed to send Intel get rom debug info comm=
and (-110)
[ 1020.194288] Bluetooth: hci0: FW download error recovery failed (-110)
[ 1030.434237] hci0: Reading supported features failed (-110)
[ 1030.434252] Bluetooth: hci0: HCI LE Coded PHY feature bit is set, but its=
 usage is not supported.
[ 1030.434480] intf 0000000075bb8ddb
[ 1030.434593] PM: resume of devices complete after 24052.790 msecs
[ 1030.434602] GFP mask restored
[ 1030.435541] OOM killer enabled.
[ 1030.435544] Restarting tasks: Starting
[ 1030.437308] mei_hdcp 0000:00:16.0-b638ab7e-94e2-4ea2-a552-d1c54b627f04: b=
ound 0000:00:02.0 (ops i915_hdcp_ops [i915])
[ 1030.438849] Restarting tasks: Done
[ 1030.438859] efivarfs: resyncing variable state
[ 1030.440563] intf 000000009b563d6e id 0000000098d1670a
[ 1030.440574] Looking for Alt no :1
[ 1030.443896] hci0: Read the legacy Intel version information
[ 1030.443899] Bluetooth: hci0: Bootloader revision 0.0 build 26 week 38 201=
5
[ 1030.444942] Bluetooth: hci0: Device revision is 16
[ 1030.444946] Bluetooth: hci0: Secure boot is enabled
[ 1030.444947] Bluetooth: hci0: OTP lock is enabled
[ 1030.444948] Bluetooth: hci0: API lock is enabled
[ 1030.444950] Bluetooth: hci0: Debug lock is disabled
[ 1030.444951] Bluetooth: hci0: Minimum firmware build 1 week 10 2014
[ 1030.447456] Bluetooth: hci0: Found device firmware: intel/ibt-12-16.sfi
[ 1030.545822] efivarfs: finished resyncing variable state
[ 1030.545840] random: crng reseeded on system resumption
[ 1030.550573] PM: suspend exit
[ 1032.101343] Bluetooth: hci0: Waiting for firmware download to complete
[ 1032.102023] Bluetooth: hci0: Firmware loaded in 1615787 usecs
[ 1032.102110] Bluetooth: hci0: Waiting for device to boot
[ 1032.115202] Bluetooth: hci0: Device booted in 12866 usecs
[ 1032.115212] Bluetooth: hci0: Found Intel DDC parameters: intel/ibt-12-16.=
ddc
[ 1032.118154] Bluetooth: hci0: Applying Intel DDC parameters completed
[ 1032.119126] Bluetooth: hci0: Firmware revision 0.1 build 19 week 44 2021
[ 1032.121057] hci0: Reading supported features failed (-16)
[ 1032.121067] Bluetooth: hci0: HCI LE Coded PHY feature bit is set, but its=
 usage is not supported.
[ 1032.146055] hci0 evt 3
[ 1032.172245] Bluetooth: MGMT ver 1.23
[ 1033.625083] wlp63s0: authenticate with e2:b9:e5:6b:fc:dd (local address=3D=
f8:34:41:99:db:4e)
[ 1033.626976] wlp63s0: send auth to e2:b9:e5:6b:fc:dd (try 1/3)
[ 1033.632545] wlp63s0: authenticated
[ 1033.632806] wlp63s0: associate with e2:b9:e5:6b:fc:dd (try 1/3)
[ 1033.634013] wlp63s0: RX AssocResp from e2:b9:e5:6b:fc:dd (capab=3D0x1011 s=
tatus=3D0 aid=3D5)
[ 1033.637072] wlp63s0: associated
[ 1033.647955] wlp63s0: Limiting TX power to 36 (36 - 0) dBm as advertised b=
y e2:b9:e5:6b:fc:dd
[ 1034.687102] intf 0000000075bb8ddb
[ 1034.687399] intf 000000009b563d6e
[ 1055.132624] [UFW BLOCK] IN=3Dwlp63s0 OUT=3D MAC=3Df8:34:41:99:db:4e:c0:25=
:06:bc:a7:4b:08:00 SRC=3D192.168.69.1 DST=3D192.168.69.238 LEN=3D60 TOS=3D0x=
00 PREC=3D0x00 TTL=3D64 ID=3D2600 DF PROTO=3DTCP SPT=3D43493 DPT=3D80 WINDOW=
=3D5840 RES=3D0x00 SYN URGP=3D0=20
[ 1058.226892] [UFW BLOCK] IN=3Dwlp63s0 OUT=3D MAC=3Df8:34:41:99:db:4e:c0:25=
:06:bc:a7:4b:08:00 SRC=3D192.168.69.1 DST=3D192.168.69.238 LEN=3D60 TOS=3D0x=
00 PREC=3D0x00 TTL=3D64 ID=3D2601 DF PROTO=3DTCP SPT=3D43493 DPT=3D80 WINDOW=
=3D5840 RES=3D0x00 SYN URGP=3D0=20

--Apple-Mail-23259308-A0A1-44B9-89ED-06F9B7325A20
Content-Type: text/plain;
	name=yoga-7.0.0-42-kernel-log-16-33.txt;
	x-apple-part-url=011C22A6-9C08-498A-8510-213784E4F892
Content-Disposition: attachment;
	filename=yoga-7.0.0-42-kernel-log-16-33.txt
Content-Transfer-Encoding: quoted-printable

Nov 07 16:33:47.525931 yoga kernel: PM: suspend entry (deep)
Nov 07 16:34:47.650855 yoga kernel: PM: suspend of devices complete after 27=
3.759 msecs
Nov 07 16:34:47.650918 yoga kernel: PM: start suspend of devices complete af=
ter 288.655 msecs
Nov 07 16:34:47.650988 yoga kernel: PM: late suspend of devices complete aft=
er 1.502 msecs
Nov 07 16:34:47.651147 yoga kernel: PM: noirq suspend of devices complete af=
ter 34.690 msecs
Nov 07 16:34:47.651624 yoga kernel: ACPI: PM: Preparing to enter system slee=
p state S3
Nov 07 16:34:47.651826 yoga kernel: ACPI: PM: Saving platform NVS memory
Nov 07 16:34:47.652617 yoga kernel: ACPI: PM: Low-level resume complete
Nov 07 16:34:47.652657 yoga kernel: ACPI: PM: Restoring platform NVS memory
Nov 07 16:34:47.652898 yoga kernel: Timekeeping suspended for 59.002 seconds=

Nov 07 16:34:47.653024 yoga kernel: PM: Triggering wakeup from IRQ 80
Nov 07 16:34:47.653326 yoga kernel: ACPI: PM: Waking up from system sleep st=
ate S3
Nov 07 16:34:47.654525 yoga kernel: PM: noirq resume of devices complete aft=
er 13.454 msecs
Nov 07 16:34:47.654620 yoga kernel: PM: early resume of devices complete aft=
er 0.590 msecs
Nov 07 16:34:47.655478 yoga kernel: usb 1-7: reset full-speed USB device num=
ber 4 using xhci_hcd
Nov 07 16:34:47.655701 yoga kernel: PM: resume of devices complete after 607=
.339 msecs
Nov 07 16:34:47.655969 yoga kernel: Bluetooth: hci0: Bootloader revision 0.0=
 build 26 week 38 2015
Nov 07 16:34:47.655986 yoga kernel: Bluetooth: hci0: Device revision is 16
Nov 07 16:34:47.656006 yoga kernel: Bluetooth: hci0: Secure boot is enabled
Nov 07 16:34:47.656019 yoga kernel: Bluetooth: hci0: OTP lock is enabled
Nov 07 16:34:47.656034 yoga kernel: Bluetooth: hci0: API lock is enabled
Nov 07 16:34:47.656046 yoga kernel: Bluetooth: hci0: Debug lock is disabled
Nov 07 16:34:47.656062 yoga kernel: Bluetooth: hci0: Minimum firmware build 1=
 week 10 2014
Nov 07 16:34:47.656082 yoga kernel: Bluetooth: hci0: Found device firmware: i=
ntel/ibt-12-16.sfi
Nov 07 16:34:47.720666 yoga kernel: PM: suspend exit
Nov 07 16:34:47.839167 yoga kernel: PM: suspend entry (deep)
Nov 07 16:36:10.293522 yoga kernel: PM: suspend of devices complete after 28=
3.751 msecs
Nov 07 16:36:10.293547 yoga kernel: PM: start suspend of devices complete af=
ter 284.073 msecs
Nov 07 16:36:10.293577 yoga kernel: PM: late suspend of devices complete aft=
er 1.381 msecs
Nov 07 16:36:10.293700 yoga kernel: PM: noirq suspend of devices complete af=
ter 34.253 msecs
Nov 07 16:36:10.293746 yoga kernel: ACPI: PM: Preparing to enter system slee=
p state S3
Nov 07 16:36:10.293798 yoga kernel: ACPI: PM: Saving platform NVS memory
Nov 07 16:36:10.294634 yoga kernel: ACPI: PM: Low-level resume complete
Nov 07 16:36:10.294663 yoga kernel: ACPI: PM: Restoring platform NVS memory
Nov 07 16:36:10.294857 yoga kernel: Timekeeping suspended for 59.772 seconds=

Nov 07 16:36:10.295081 yoga kernel: PM: Triggering wakeup from IRQ 80
Nov 07 16:36:10.295601 yoga kernel: ACPI: PM: Waking up from system sleep st=
ate S3
Nov 07 16:36:10.297155 yoga kernel: PM: noirq resume of devices complete aft=
er 18.415 msecs
Nov 07 16:36:10.297646 yoga kernel: PM: early resume of devices complete aft=
er 0.647 msecs
Nov 07 16:36:10.298455 yoga kernel: usb 1-7: reset full-speed USB device num=
ber 4 using xhci_hcd
Nov 07 16:36:10.299253 yoga kernel: Bluetooth: hci0: command 0xfc09 tx timeo=
ut
Nov 07 16:36:10.299302 yoga kernel: Bluetooth: hci0: Resetting usb device.
Nov 07 16:36:10.299326 yoga kernel: Bluetooth: hci0: Failed to send firmware=
 data (-110)
Nov 07 16:36:10.299350 yoga kernel: Bluetooth: hci0: FW download error recov=
ery failed (-110)
Nov 07 16:36:10.299383 yoga kernel: Bluetooth: hci0: Reading supported featu=
res failed (-110)
Nov 07 16:36:10.299441 yoga kernel: Bluetooth: hci0: Error reading debug fea=
tures
Nov 07 16:36:10.299478 yoga kernel: Bluetooth: hci0: HCI LE Coded PHY featur=
e bit is set, but its usage is not supported.
Nov 07 16:36:10.299502 yoga kernel: PM: resume of devices complete after 222=
38.901 msecs
Nov 07 16:36:10.299823 yoga kernel: Bluetooth: hci0: Bootloader revision 0.0=
 build 26 week 38 2015
Nov 07 16:36:10.299852 yoga kernel: Bluetooth: hci0: Device revision is 16
Nov 07 16:36:10.299875 yoga kernel: Bluetooth: hci0: Secure boot is enabled
Nov 07 16:36:10.299894 yoga kernel: Bluetooth: hci0: OTP lock is enabled
Nov 07 16:36:10.299920 yoga kernel: Bluetooth: hci0: API lock is enabled
Nov 07 16:36:10.299958 yoga kernel: Bluetooth: hci0: Debug lock is disabled
Nov 07 16:36:10.300018 yoga kernel: Bluetooth: hci0: Minimum firmware build 1=
 week 10 2014
Nov 07 16:36:10.300047 yoga kernel: Bluetooth: hci0: Found device firmware: i=
ntel/ibt-12-16.sfi
Nov 07 16:36:10.352350 yoga kernel: PM: suspend exit
Nov 07 16:36:10.467276 yoga kernel: PM: suspend entry (deep)
Nov 07 16:37:09.169131 yoga kernel: PM: suspend of devices complete after 11=
3.569 msecs
Nov 07 16:37:09.169147 yoga kernel: PM: start suspend of devices complete af=
ter 118.594 msecs
Nov 07 16:37:09.169168 yoga kernel: PM: late suspend of devices complete aft=
er 1.560 msecs
Nov 07 16:37:09.169211 yoga kernel: PM: noirq suspend of devices complete af=
ter 34.720 msecs
Nov 07 16:37:09.169229 yoga kernel: ACPI: PM: Preparing to enter system slee=
p state S3
Nov 07 16:37:09.169334 yoga kernel: ACPI: PM: Saving platform NVS memory
Nov 07 16:37:09.169886 yoga kernel: ACPI: PM: Low-level resume complete
Nov 07 16:37:09.169929 yoga kernel: ACPI: PM: Restoring platform NVS memory
Nov 07 16:37:09.170182 yoga kernel: Timekeeping suspended for 36.350 seconds=

Nov 07 16:37:09.170292 yoga kernel: PM: Triggering wakeup from IRQ 80
Nov 07 16:37:09.170583 yoga kernel: ACPI: PM: Waking up from system sleep st=
ate S3
Nov 07 16:37:09.172340 yoga kernel: PM: noirq resume of devices complete aft=
er 17.869 msecs
Nov 07 16:37:09.172373 yoga kernel: PM: early resume of devices complete aft=
er 0.597 msecs
Nov 07 16:37:09.173180 yoga kernel: usb 1-7: reset full-speed USB device num=
ber 4 using xhci_hcd
Nov 07 16:37:09.173457 yoga kernel: Bluetooth: hci0: command 0xfc09 tx timeo=
ut
Nov 07 16:37:09.173488 yoga kernel: Bluetooth: hci0: Resetting usb device.
Nov 07 16:37:09.173502 yoga kernel: Bluetooth: hci0: Failed to send firmware=
 data (-110)
Nov 07 16:37:09.173515 yoga kernel: Bluetooth: hci0: FW download error recov=
ery failed (-110)
Nov 07 16:37:09.173530 yoga kernel: Bluetooth: hci0: Reading supported featu=
res failed (-110)
Nov 07 16:37:09.173542 yoga kernel: Bluetooth: hci0: Error reading debug fea=
tures
Nov 07 16:37:09.173559 yoga kernel: Bluetooth: hci0: HCI LE Coded PHY featur=
e bit is set, but its usage is not supported.
Nov 07 16:37:09.173571 yoga kernel: PM: resume of devices complete after 221=
17.688 msecs

--Apple-Mail-23259308-A0A1-44B9-89ED-06F9B7325A20--
