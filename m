Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797005980;
	b=nmY9+QO8Eh+CbWeoTc7yIoJ1Jrr3hc+aNlK0Z2w+NGxNUrhaRmVy0diK3FCCGdQOEMoM
	 CoUgOzVxUDTnOFMwVGT9uJqTHYGGrwHjWcfmKnBn6+40jvz0Oc/PTWPLY81VRoegsNsiz
	 AEUPGxwlcvQTRUAKqQrH9MPHSe6vZX64WlfJiZ32TiYRzXd7yjOok8yix6miqR2kJ+P4t
	 /C6uOcOTskrsFuptzrCEITC66BvUPw9BSre5Kc7aNhSx8RPQIeNPrWxGZKBW2S/8wVrYL
	 rueP6OLT84rerxZ9/8+DlJMyQc/YVsrd/Ix9KRu4yhPoyN/8KtYF65eksRl78J7MfJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=jPzbEtnQHYn725l0n/D3Nk0icmhhpAIWE2bScZk5mmo=;
	b=o3WdKxQzMtt3C9Mht9itJigLrXhhDm5MgdpW0mvba5IC20YX7qpFETtOc1gGF5Iwl0oN
	 smZvcJUFI7qSOPNFgVESoDTvERduJtm93jaBj516BNBdABZMCLDtnhn/24O1JW8lZAqLT
	 ybHYQu0X0iZsX0ajev09IQlhIHfUhOHD2h+P7SJbDYNxRUGMXwhqqn5cMEZM1u0djdzR1
	 gY1Aq0W7vx0APj/EMgRfsd4Kz92cfAywbLeKQ8ku5dhpyCfuW/CYQKr0UEkFSvAwkDnQ2
	 F10Fm73jEorAaW9hRilY7T/1LtF9JBhG35sUDvdWXU/pImRH+D55iGwG0YRFBaT148w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OS6kc75h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C03AE606A6B6
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C03AE606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OS6kc75h
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4d26094beso7993597b3.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:19:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797005978; cv=none;
        d=google.com; s=arc-20260327;
        b=efsVwISVWFYB4j+E6yRNxOaS69u90iGNv38O7d90mBzk8dokbYQtDTBOg2CoWfHpDX
         mX4GD/NtVl+xdm5NLp/D+y4C0CwX/2OHA9QK/ahEYQKPzt9WlNRPFFStsSjtc4wkgBV0
         1ejxSm7Iu55q81znINCJaowmL68bVIhxMxAmj1xA8rj622pj6fpEH0RYb5CKuj6Va8fF
         lTpg6fxkiO3wYNuYY8ybCtPYDx2JJu1v8/PdokH/bx1uz+x6HXzJ5ql0Yzs/4UwrQ6DO
         GTKk1wgaVMQ3z1+RsJi8VxSyDLuie9LVKUJDR4rcHGSgCtBA5AO+NgOJplyMDg1FAWU2
         +yRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jPzbEtnQHYn725l0n/D3Nk0icmhhpAIWE2bScZk5mmo=;
        fh=o/zR+mQSMzJWr18GIo2ccdGtvcPJ6RL/pgE1y25qSOA=;
        b=JDXex5RuEdjF3jm6wEGO/JzahpMrmdwqAEM5YlL3QpnDQ6XdKs8puJqkVLd7ma8rlN
         FnvuPH2ZE5LFJtTVFDV9Oh5xM3dzO7XO+o3zWzoa9SGFL/qyTrp8OKdWKESzhD2KD5wt
         Y77jtaAbsl9iSYFFoTEx3MkKH88bAgH6UPc2TEEkyoN8XPLutp/WBjAQcm1PrII5CU20
         Aw7nRRR+X3hRSkcuXazaonBS5fAz58+6J7v463wvjEUs9CtkEfQuKlEE8VZUk0OOrben
         fMFNHcz8a3upGcT2rnL5yV1MNPIAoMWQ6Up1f0TWXSTZl40FMy3HwcZW/d/ELQH5Ompt
         RVwg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005978; x=1797610778; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jPzbEtnQHYn725l0n/D3Nk0icmhhpAIWE2bScZk5mmo=;
        b=OS6kc75h4lUV580rpcSGpoLGS+AFzFV+/fFJBF5/ujwkm8YH3Zwd3ITbjEGKQzjv+7
         Qf+Joj6qkYlSoHGGOSpkAUrNvnoiUTshnTikmp9YSFKSMvxhlDJLozXqERyu9CQAZQBr
         d7FrMoGwikT3zmkvLLj5r+uvr3ylewaf6qtum0Glw+Pdl1UG+ZVeFiKNdN2Sm1imtSWZ
         OPWZo0fO40xN6tDirQxxv9GyydXJigLgzyZbS/HVrKpRLJIZjV+ZJmSH6/ZoP34iFgw0
         juCaTqp6QXOD6twodeFNLyiuH7gYlw7W6qDPTs4ZSm3YBQKuvdnw1WVEsfhe+QqYILlY
         uzPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005978; x=1797610778;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jPzbEtnQHYn725l0n/D3Nk0icmhhpAIWE2bScZk5mmo=;
        b=j3KxpyX+I89EFGsH0KuIj5/EZAQ3IY5TLMM3idLvuNaEl7qrumneXd5vgK5wl4NX+j
         lTqKzO1iBthZM03MG8TqwkAl0700vxPRXpLO3OTHZIj4Hu+nfmGw8cGJbXIK+VAaDw+b
         dYdxXX8aDirbCzMVnQa1pzGpIW3oMF4mXNGNSkFFfn2NVgUcp2+lpgGinlkKy3AllpQD
         9qcFSnn3rBOt+SGqsOt7pnWFtdEP/fwiVkSwiF87yfw8SANYQ2v9ZfPrwKPReA4wI5xE
         qeteCxNKukuJq1xFVjHShQd8ZISs+CILuHpjdaEDjv6OgZvoK4UC5p3Mhpc2YEx80T+w
         z9uA==
X-Gm-Message-State: AB4q+uHBGF0FDF6wdh4sQN4Hh8cw3GxVWiyFl4cxIb3qM85c0oQWpeh1
	44+KZJI+iWhQhJfH4JW9uey6KuMxUwgEfCSqsUWb4MUJKuv8uJ6XqXauKayCDBk23G917Z5ankn
	esO40UGVDq312Pk++WrD9ZmDBer+6C97C47wKqCg=
X-Gm-Gg: AZFdTZcjaIbRo4KMK3XTGNzB3dzpgqVEQQmPI2ygQXjhp6yqFChWnS/1G/EuTIrFkYH
	byfORfKskXTvwhO8L4lDZnnSLU7KE+hk+5m2pZIU5crCeCkhUamdAFdTpD9ZBPGHhlFDRdpd8IH
	KdwKxpWiHFN8aW/AjvfWtJ6x4GBd7YziR+KTvA4J9At0BkkXOUVk+Nx9aoomgO3yvozgJ8hChUW
	DCmKPRHz6yDqRVkH14KkKPmH0Shgrh7kGBi1UsPu1f+9hMA/lKnYV8PCbg/cZjxLiIdiy0P34X/
	416WfrF5iY8yN61e0JanZU7yhvG6bu9nf23PqGP/2SSykErdpS1pxOwV2bYiiLwYgdvx9vDF9bR
	k/f5ilAtQRNiXq3RXgCohBy7kV/XN9vAWZaLzIiQgJbYrysDZ9NQ0M/u87jQylszNUov1tmGpKR
	jIGMi0rXiREYmcavdLjxdZ82/cbMns0Jlk3zOo7mU19iDR7BhIiVatViYB+hc=
X-Received: by 2002:a05:690c:f15:b0:8b4:d6ad:5638 with SMTP id
 00721157ae682-8b75ea81a78mr16736957b3.13.1797005977175; Fri, 11 Dec 2026
 08:19:37 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179693796998.103668.13800494501613056742@txemaleon.com> <6b1b5490.2bb922dd.128e88.7894@mx.google.com>
In-Reply-To: <6b1b5490.2bb922dd.128e88.7894@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Fri, 11 Dec 2026 11:19:24 -0500
X-Gm-Features: Aa3M54qxRVdgZJ3ejCEv7jzTkRSZ8l3E-c6GX96CCJJPgsD0lWPSCf3helEg0mI
Message-ID: <CABBYNZL+su7JPP_qY05T5ANdQsOa9UqskbbynAbYS6S-GczBMw@mail.gmail.com>
Subject: Re: Preserve AVRCP across A2DP role changes
To: linux-bluetooth@vger.kernel.org
Cc: soy@txemaleon.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Thu, Dec 10, 2026 at 8:40=E2=80=AFPM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1239089/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    FAIL      0.72 seconds
> GitLint                       PASS      0.46 seconds
> BuildEll                      PASS      12.90 seconds
> BluezMake                     FAIL      160.76 seconds
> MakeCheck                     FAIL      16.36 seconds
> MakeDistcheck                 PASS      94.76 seconds
> CheckValgrind                 FAIL      82.45 seconds
> CheckSmatch                   FAIL      166.34 seconds
> bluezmakeextell               FAIL      54.18 seconds
> TestFunctional                ERROR     160.87 seconds
> IncrementalBuild              FAIL      171.83 seconds
> ScanBuild                     FAIL      296.34 seconds
>
> Details
> ##############################
> Test: CheckPatch - FAIL
> Desc: Run checkpatch.pl script
> Output:
> [BlueZ,v2,2/2] policy: Release AVRCP after the last A2DP role
> WARNING:LONG_LINE: line length of 84 exceeds 80 columns
> #185: FILE: plugins/policy.c:264:
> +               struct btd_service *service =3D btd_device_get_service(de=
v, roles[i]);
>
> WARNING:LONG_LINE: line length of 86 exceeds 80 columns
> #217: FILE: plugins/policy.c:296:
> +       if (service && btd_service_get_state(service) =3D=3D BTD_SERVICE_=
STATE_CONNECTING)
>
> /home/runner/work/bluez/bluez/src/patch/15077299.patch total: 0 errors, 2=
 warnings, 202 lines checked
>
> NOTE: For some of the reported defects, checkpatch may be able to
>       mechanically convert to the typical style using --fix or --fix-inpl=
ace.
>
> /home/runner/work/bluez/bluez/src/patch/15077299.patch has style problems=
, please review.
>
> NOTE: Ignored message types: COMMIT_MESSAGE COMPLEX_MACRO CONST_STRUCT FI=
LE_PATH_CHANGES MISSING_SIGN_OFF PREFER_PACKED SPDX_LICENSE_TAG SPLIT_STRIN=
G SSCANF_TO_KSTRTO
>
> NOTE: If any of the errors are false positives, please report
>       them to the maintainer, see CHECKPATCH in MAINTAINERS.
>
>
> ##############################
> Test: BluezMake - FAIL
> Desc: Build BlueZ
> Output:
>
> tools/mgmt-tester.c: In function =E2=80=98main=E2=80=99:
> tools/mgmt-tester.c:14582:5: note: variable tracking size limit exceeded =
with =E2=80=98-fvar-tracking-assignments=E2=80=99, retrying without
> 14582 | int main(int argc, char *argv[])
>       |     ^~~~
> unit/test-avdtp.c: In function =E2=80=98main=E2=80=99:
> unit/test-avdtp.c:766:5: note: variable tracking size limit exceeded with=
 =E2=80=98-fvar-tracking-assignments=E2=80=99, retrying without
>   766 | int main(int argc, char *argv[])
>       |     ^~~~
> unit/test-avrcp.c: In function =E2=80=98main=E2=80=99:
> unit/test-avrcp.c:1382:5: note: variable tracking size limit exceeded wit=
h =E2=80=98-fvar-tracking-assignments=E2=80=99, retrying without
>  1382 | int main(int argc, char *argv[])
>       |     ^~~~
> plugins/policy.c: In function =E2=80=98policy_avrcp_service=E2=80=99:
> plugins/policy.c:269:17: error: enumeration value =E2=80=98BTD_SERVICE_ST=
ATE_UNAVAILABLE=E2=80=99 not handled in switch [-Werror=3Dswitch-enum]
>   269 |                 switch (btd_service_get_state(service)) {
>       |                 ^~~~~~
> plugins/policy.c:269:17: error: enumeration value =E2=80=98BTD_SERVICE_ST=
ATE_DISCONNECTED=E2=80=99 not handled in switch [-Werror=3Dswitch-enum]
> plugins/policy.c:269:17: error: enumeration value =E2=80=98BTD_SERVICE_ST=
ATE_DISCONNECTING=E2=80=99 not handled in switch [-Werror=3Dswitch-enum]
> cc1: all warnings being treated as errors
> make[1]: *** [Makefile:8752: plugins/bluetoothd-policy.o] Error 1
> make[1]: *** Waiting for unfinished jobs....
> make: *** [Makefile:4300: all] Error 2
> ##############################
> Test: MakeCheck - FAIL
> Desc: Run Bluez Make Check
> Output:
>
> plugins/policy.c: In function =E2=80=98policy_avrcp_service=E2=80=99:
> plugins/policy.c:269:17: error: enumeration value =E2=80=98BTD_SERVICE_ST=
ATE_UNAVAILABLE=E2=80=99 not handled in switch [-Werror=3Dswitch-enum]
>   269 |                 switch (btd_service_get_state(service)) {
>       |                 ^~~~~~
> plugins/policy.c:269:17: error: enumeration value =E2=80=98BTD_SERVICE_ST=
ATE_DISCONNECTED=E2=80=99 not handled in switch [-Werror=3Dswitch-enum]
> plugins/policy.c:269:17: error: enumeration value =E2=80=98BTD_SERVICE_ST=
ATE_DISCONNECTING=E2=80=99 not handled in switch [-Werror=3Dswitch-enum]
> cc1: all warnings being treated as errors
> make[1]: *** [Makefile:8752: plugins/bluetoothd-policy.o] Error 1
> make: *** [Makefile:11105: check] Error 2
> ##############################
> Test: CheckValgrind - FAIL
> Desc: Run Bluez Make Check with Valgrind
> Output:
>
> tools/mgmt-tester.c: In function =E2=80=98main=E2=80=99:
> tools/mgmt-tester.c:14582:5: note: variable tracking size limit exceeded =
with =E2=80=98-fvar-tracking-assignments=E2=80=99, retrying without
> 14582 | int main(int argc, char *argv[])
>       |     ^~~~
> plugins/policy.c: In function =E2=80=98policy_avrcp_service=E2=80=99:
> plugins/policy.c:269:17: error: enumeration value =E2=80=98BTD_SERVICE_ST=
ATE_UNAVAILABLE=E2=80=99 not handled in switch [-Werror=3Dswitch-enum]
>   269 |                 switch (btd_service_get_state(service)) {
>       |                 ^~~~~~
> plugins/policy.c:269:17: error: enumeration value =E2=80=98BTD_SERVICE_ST=
ATE_DISCONNECTED=E2=80=99 not handled in switch [-Werror=3Dswitch-enum]
> plugins/policy.c:269:17: error: enumeration value =E2=80=98BTD_SERVICE_ST=
ATE_DISCONNECTING=E2=80=99 not handled in switch [-Werror=3Dswitch-enum]
> cc1: all warnings being treated as errors
> make[1]: *** [Makefile:8752: plugins/bluetoothd-policy.o] Error 1
> make[1]: *** Waiting for unfinished jobs....
> make: *** [Makefile:11105: check] Error 2
> ##############################
> Test: CheckSmatch - FAIL
> Desc: Run smatch tool with source
> Output:
>
> src/shared/crypto.c:271:21: warning: Variable length array is used.
> src/shared/crypto.c:272:23: warning: Variable length array is used.
> src/shared/gatt-helpers.c:845:31: warning: Variable length array is used.
> src/shared/gatt-helpers.c:925:31: warning: Variable length array is used.
> src/shared/gatt-helpers.c:1462:31: warning: Variable length array is used=
.
> src/shared/gatt-helpers.c:1495:23: warning: Variable length array is used=
.
> src/shared/bap.c:317:25: warning: array of flexible structures
> src/shared/bap.c: note: in included file:
> ./src/shared/ascs.h:88:25: warning: array of flexible structures
> src/shared/shell.c: note: in included file (through /usr/include/x86_64-l=
inux-gnu//sys/ioctl.h, /usr/include/x86_64-linux-gnu//sys/epoll.h, src/shar=
ed/mainloop.h):
> /usr/include/x86_64-linux-gnu//sys/ttydefaults.h:55:9: warning: preproces=
sor token CTRL redefined
> src/shared/shell.c: note: in included file (through /usr/include/readline=
/keymaps.h, /usr/include/readline/readline.h):
> /usr/include/readline/chardefs.h:51:9: this was the original definition
> src/shared/crypto.c:271:21: warning: Variable length array is used.
> src/shared/crypto.c:272:23: warning: Variable length array is used.
> src/shared/gatt-helpers.c:845:31: warning: Variable length array is used.
> src/shared/gatt-helpers.c:925:31: warning: Variable length array is used.
> src/shared/gatt-helpers.c:1462:31: warning: Variable length array is used=
.
> src/shared/gatt-helpers.c:1495:23: warning: Variable length array is used=
.
> src/shared/bap.c:317:25: warning: array of flexible structures
> src/shared/bap.c: note: in included file:
> ./src/shared/ascs.h:88:25: warning: array of flexible structures
> src/shared/shell.c: note: in included file (through /usr/include/x86_64-l=
inux-gnu//sys/ioctl.h, /usr/include/x86_64-linux-gnu//sys/epoll.h, src/shar=
ed/mainloop.h):
> /usr/include/x86_64-linux-gnu//sys/ttydefaults.h:55:9: warning: preproces=
sor token CTRL redefined
> src/shared/shell.c: note: in included file (through /usr/include/readline=
/keymaps.h, /usr/include/readline/readline.h):
> /usr/include/readline/chardefs.h:51:9: this was the original definition
> tools/mesh-cfgtest.c:1453:17: warning: unknown escape sequence: '\%'
> tools/sco-tester.c: note: in included file:
> ./lib/bluetooth/bluetooth.h:351:15: warning: array of flexible structures
> ./lib/bluetooth/bluetooth.h:356:31: warning: array of flexible structures
> tools/bneptest.c:634:39: warning: unknown escape sequence: '\%'
> tools/seq2bseq.c:57:26: warning: Variable length array is used.
> client/btpclient/gatt.c: note: in included file:
> ./src/shared/btp.h:338:41: warning: array of flexible structures
> ./src/shared/btp.h:343:55: warning: array of flexible structures
> ./src/shared/btp.h:366:47: warning: array of flexible structures
> ./src/shared/btp.h:395:42: warning: array of flexible structures
> src/advertising.c: note: in included file:
> ./src/shared/mgmt.h:95:25: error: redefinition of unsigned int enum mgmt_=
io_capability
> src/agent.c: note: in included file:
> src/shared/queue.h:19:20: error: redefinition of struct queue_entry
> src/adv_monitor.c: note: in included file:
> ./src/shared/mgmt.h:95:25: error: redefinition of unsigned int enum mgmt_=
io_capability
> unit/avctp.c:505:34: warning: Variable length array is used.
> unit/avctp.c:556:34: warning: Variable length array is used.
> unit/test-avrcp.c:374:26: warning: Variable length array is used.
> unit/test-avrcp.c:399:26: warning: Variable length array is used.
> unit/test-avrcp.c:415:24: warning: Variable length array is used.
> unit/avrcp-lib.c:1085:34: warning: Variable length array is used.
> unit/avrcp-lib.c:1583:34: warning: Variable length array is used.
> unit/avrcp-lib.c:1612:34: warning: Variable length array is used.
> unit/avrcp-lib.c:1638:34: warning: Variable length array is used.
> src/agent.c: note: in included file:
> src/shared/queue.h:19:20: error: redefinition of struct queue_entry
> src/advertising.c: note: in included file:
> ./src/shared/mgmt.h:95:25: error: redefinition of unsigned int enum mgmt_=
io_capability
> src/adv_monitor.c: note: in included file:
> ./src/shared/mgmt.h:95:25: error: redefinition of unsigned int enum mgmt_=
io_capability
> src/main.c: note: in included file (through src/device.h):
> ./src/shared/queue.h:19:20: error: redefinition of struct queue_entry
> mesh/mesh-io-mgmt.c:525:67: warning: Variable length array is used.
> src/shared/crypto.c:271:21: warning: Variable length array is used.
> src/shared/crypto.c:272:23: warning: Variable length array is used.
> src/shared/gatt-helpers.c:845:31: warning: Variable length array is used.
> src/shared/gatt-helpers.c:925:31: warning: Variable length array is used.
> src/shared/gatt-helpers.c:1462:31: warning: Variable length array is used=
.
> src/shared/gatt-helpers.c:1495:23: warning: Variable length array is used=
.
> src/shared/bap.c:317:25: warning: array of flexible structures
> src/shared/bap.c: note: in included file:
> ./src/shared/ascs.h:88:25: warning: array of flexible structures
> src/shared/shell.c: note: in included file (through /usr/include/x86_64-l=
inux-gnu//sys/ioctl.h, /usr/include/x86_64-linux-gnu//sys/epoll.h, src/shar=
ed/mainloop.h):
> /usr/include/x86_64-linux-gnu//sys/ttydefaults.h:55:9: warning: preproces=
sor token CTRL redefined
> src/shared/shell.c: note: in included file (through /usr/include/readline=
/keymaps.h, /usr/include/readline/readline.h):
> /usr/include/readline/chardefs.h:51:9: this was the original definition
> monitor/packet.c:2293:26: warning: Variable length array is used.
> monitor/packet.c: note: in included file:
> monitor/bt.h:4220:52: warning: array of flexible structures
> monitor/bt.h:4208:40: warning: array of flexible structures
> monitor/msft.c: note: in included file:
> monitor/msft.h:88:44: warning: array of flexible structures
> tools/rctest.c:631:33: warning: non-ANSI function declaration of function=
 'automated_send_recv'
> tools/hex2hcd.c:136:26: warning: Variable length array is used.
> tools/meshctl.c:324:33: warning: non-ANSI function declaration of functio=
n 'forget_mesh_devices'
> tools/mesh-gatt/node.c:456:39: warning: non-ANSI function declaration of =
function 'node_get_local_node'
> tools/mesh-gatt/net.c:1239:30: warning: non-ANSI function declaration of =
function 'get_next_seq'
> tools/mesh-gatt/net.c:2193:29: warning: non-ANSI function declaration of =
function 'net_get_default_ttl'
> tools/mesh-gatt/net.c:2207:26: warning: non-ANSI function declaration of =
function 'net_get_seq_num'
> ell/log.c:431:65: warning: non-ANSI function declaration of function 'reg=
ister_debug_section'
> ell/log.c:439:68: warning: non-ANSI function declaration of function 'fre=
e_debug_sections'
> ell/random.c:60:42: warning: non-ANSI function declaration of function 'l=
_getrandom_is_supported'
> ell/cipher.c:660:28: warning: non-ANSI function declaration of function '=
init_supported'
> ell/checksum.c:382:28: warning: non-ANSI function declaration of function=
 'init_supported'
> ell/checksum.c:444:47: warning: non-ANSI function declaration of function=
 'l_checksum_cmac_aes_supported'
> ell/cipher.c:519:24: warning: Variable length array is used.
> ell/cert-crypto.c:36:33: warning: Variable length array is used.
> ell/cert-crypto.c:142:36: warning: Variable length array is used.
> ell/cert-crypto.c:198:36: warning: Variable length array is used.
> ell/cert-crypto.c:251:31: warning: Variable length array is used.
> ell/key.c:550:25: warning: Variable length array is used.
> ell/dbus-service.c:548:49: warning: non-ANSI function declaration of func=
tion '_dbus_object_tree_new'
> ell/dbus-filter.c:233:46: warning: Variable length array is used.
> ell/tls.c:45:25: warning: Variable length array is used.
> ell/tls.c:86:22: warning: Variable length array is used.
> ell/tls.c:86:46: warning: Variable length array is used.
> ell/tls.c:1819:26: warning: Variable length array is used.
> ell/tls-suites.c:1079:25: warning: Variable length array is used.
> ell/tls-suites.c:1081:34: warning: Variable length array is used.
> ell/tls-suites.c:1084:41: warning: Variable length array is used.
> ell/tls-suites.c:1133:41: warning: Variable length array is used.
> emulator/bthost.c:718:28: warning: Variable length array is used.
> emulator/bthost.c:719:32: warning: Variable length array is used.
> emulator/bthost.c:972:28: warning: Variable length array is used.
> emulator/bthost.c:1006:28: warning: Variable length array is used.
> emulator/bthost.c:1007:32: warning: Variable length array is used.
> plugins/policy.c: In function =E2=80=98policy_avrcp_service=E2=80=99:
> plugins/policy.c:269:17: error: enumeration value =E2=80=98BTD_SERVICE_ST=
ATE_UNAVAILABLE=E2=80=99 not handled in switch [-Werror=3Dswitch-enum]
>   269 |                 switch (btd_service_get_state(service)) {
>       |                 ^~~~~~
> plugins/policy.c:269:17: error: enumeration value =E2=80=98BTD_SERVICE_ST=
ATE_DISCONNECTED=E2=80=99 not handled in switch [-Werror=3Dswitch-enum]
> plugins/policy.c:269:17: error: enumeration value =E2=80=98BTD_SERVICE_ST=
ATE_DISCONNECTING=E2=80=99 not handled in switch [-Werror=3Dswitch-enum]
> cc1: all warnings being treated as errors
> make[1]: *** [Makefile:8752: plugins/bluetoothd-policy.o] Error 1
> make[1]: *** Waiting for unfinished jobs....
> make: *** [Makefile:4300: all] Error 2
> ##############################
> Test: bluezmakeextell - FAIL
> Desc: Build Bluez with External ELL
> Output:
>
> plugins/policy.c: In function =E2=80=98policy_avrcp_service=E2=80=99:
> plugins/policy.c:269:17: error: enumeration value =E2=80=98BTD_SERVICE_ST=
ATE_UNAVAILABLE=E2=80=99 not handled in switch [-Werror=3Dswitch-enum]
>   269 |                 switch (btd_service_get_state(service)) {
>       |                 ^~~~~~
> plugins/policy.c:269:17: error: enumeration value =E2=80=98BTD_SERVICE_ST=
ATE_DISCONNECTED=E2=80=99 not handled in switch [-Werror=3Dswitch-enum]
> plugins/policy.c:269:17: error: enumeration value =E2=80=98BTD_SERVICE_ST=
ATE_DISCONNECTING=E2=80=99 not handled in switch [-Werror=3Dswitch-enum]
> cc1: all warnings being treated as errors
> make[1]: *** [Makefile:8752: plugins/bluetoothd-policy.o] Error 1
> make[1]: *** Waiting for unfinished jobs....
> make: *** [Makefile:4300: all] Error 2
> ##############################
> Test: TestFunctional - ERROR
> Desc: Run test-functional
> Output:
> Failed to build BlueZ:
> Failed to build BlueZ
> ##############################
> Test: IncrementalBuild - FAIL
> Desc: Incremental build with the patches in the series
> Output:
>
> plugins/policy.c: In function =E2=80=98policy_avrcp_service=E2=80=99:
> plugins/policy.c:269:17: error: enumeration value =E2=80=98BTD_SERVICE_ST=
ATE_UNAVAILABLE=E2=80=99 not handled in switch [-Werror=3Dswitch-enum]
>   269 |                 switch (btd_service_get_state(service)) {
>       |                 ^~~~~~
> plugins/policy.c:269:17: error: enumeration value =E2=80=98BTD_SERVICE_ST=
ATE_DISCONNECTED=E2=80=99 not handled in switch [-Werror=3Dswitch-enum]
> plugins/policy.c:269:17: error: enumeration value =E2=80=98BTD_SERVICE_ST=
ATE_DISCONNECTING=E2=80=99 not handled in switch [-Werror=3Dswitch-enum]
> cc1: all warnings being treated as errors
> make[1]: *** [Makefile:8752: plugins/bluetoothd-policy.o] Error 1
> make[1]: *** Waiting for unfinished jobs....
> make: *** [Makefile:4300: all] Error 2
> [BlueZ,v2,2/2] policy: Release AVRCP after the last A2DP role
>
> plugins/policy.c: In function =E2=80=98policy_avrcp_service=E2=80=99:
> plugins/policy.c:269:17: error: enumeration value =E2=80=98BTD_SERVICE_ST=
ATE_UNAVAILABLE=E2=80=99 not handled in switch [-Werror=3Dswitch-enum]
>   269 |                 switch (btd_service_get_state(service)) {
>       |                 ^~~~~~
> plugins/policy.c:269:17: error: enumeration value =E2=80=98BTD_SERVICE_ST=
ATE_DISCONNECTED=E2=80=99 not handled in switch [-Werror=3Dswitch-enum]
> plugins/policy.c:269:17: error: enumeration value =E2=80=98BTD_SERVICE_ST=
ATE_DISCONNECTING=E2=80=99 not handled in switch [-Werror=3Dswitch-enum]
> cc1: all warnings being treated as errors
> make[1]: *** [Makefile:8752: plugins/bluetoothd-policy.o] Error 1
> make[1]: *** Waiting for unfinished jobs....
> make: *** [Makefile:4300: all] Error 2
> ##############################
> Test: ScanBuild - FAIL
> Desc: Run Scan Build
> Output:
>
> src/shared/gatt-client.c:704:2: warning: Use of memory after it is freed =
[unix.Malloc]
>   704 |         discovery_op_complete(op, false, att_ecode);
>       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> src/shared/gatt-client.c:1111:2: warning: Use of memory after it is freed=
 [unix.Malloc]
>  1111 |         discovery_op_complete(op, success, att_ecode);
>       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> src/shared/gatt-client.c:1311:2: warning: Use of memory after it is freed=
 [unix.Malloc]
>  1311 |         discovery_op_complete(op, success, att_ecode);
>       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> src/shared/gatt-client.c:1376:2: warning: Use of memory after it is freed=
 [unix.Malloc]
>  1376 |         discovery_op_complete(op, success, att_ecode);
>       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> src/shared/gatt-client.c:1739:56: warning: Use of memory after it is free=
d [unix.Malloc]
>  1739 |         notify_data->chrc->ccc_write_id =3D notify_data->att_id =
=3D att_id;
>       |                                           ~~~~~~~~~~~~~~~~~~~ ^
> src/shared/gatt-client.c:3463:2: warning: Use of memory after it is freed=
 [unix.Malloc]
>  3463 |         complete_write_long_op(req, success, 0, false);
>       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> src/shared/gatt-client.c:3485:2: warning: Use of memory after it is freed=
 [unix.Malloc]
>  3485 |         request_unref(req);
>       |         ^~~~~~~~~~~~~~~~~~
> 7 warnings generated.
> src/shared/rap.c:3936:30: warning: Assigned value is uninitialized [core.=
uninitialized.Assign]
>  3936 |                         out->tone_pct[k].i_sample =3D tone_pct_i[=
k];
>       |                                                   ^ ~~~~~~~~~~~~~
> src/shared/rap.c:4981:13: warning: Use of memory after it is freed [unix.=
Malloc]
>  4981 |         attached =3D queue_find(sessions, NULL, rap);
>       |                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 2 warnings generated.
> src/shared/bap.c:1683:8: warning: Use of memory after it is freed [unix.M=
alloc]
>  1683 |         bap =3D bt_bap_ref_safe(bap);
>       |               ^~~~~~~~~~~~~~~~~~~~
> 1 warning generated.
> src/shared/gatt-client.c:704:2: warning: Use of memory after it is freed =
[unix.Malloc]
>   704 |         discovery_op_complete(op, false, att_ecode);
>       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> src/shared/gatt-client.c:1111:2: warning: Use of memory after it is freed=
 [unix.Malloc]
>  1111 |         discovery_op_complete(op, success, att_ecode);
>       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> src/shared/gatt-client.c:1311:2: warning: Use of memory after it is freed=
 [unix.Malloc]
>  1311 |         discovery_op_complete(op, success, att_ecode);
>       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> src/shared/gatt-client.c:1376:2: warning: Use of memory after it is freed=
 [unix.Malloc]
>  1376 |         discovery_op_complete(op, success, att_ecode);
>       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> src/shared/gatt-client.c:1739:56: warning: Use of memory after it is free=
d [unix.Malloc]
>  1739 |         notify_data->chrc->ccc_write_id =3D notify_data->att_id =
=3D att_id;
>       |                                           ~~~~~~~~~~~~~~~~~~~ ^
> src/shared/gatt-client.c:3463:2: warning: Use of memory after it is freed=
 [unix.Malloc]
>  3463 |         complete_write_long_op(req, success, 0, false);
>       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> src/shared/gatt-client.c:3485:2: warning: Use of memory after it is freed=
 [unix.Malloc]
>  3485 |         request_unref(req);
>       |         ^~~~~~~~~~~~~~~~~~
> 7 warnings generated.
> tools/hciattach.c:817:7: warning: Although the value stored to 'n' is use=
d in the enclosing expression, the value is never actually read from 'n' [d=
eadcode.DeadStores]
>   817 |         if ((n =3D read_hci_event(fd, resp, 10)) < 0) {
>       |              ^   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> tools/hciattach.c:865:7: warning: Although the value stored to 'n' is use=
d in the enclosing expression, the value is never actually read from 'n' [d=
eadcode.DeadStores]
>   865 |         if ((n =3D read_hci_event(fd, resp, 4)) < 0) {
>       |              ^   ~~~~~~~~~~~~~~~~~~~~~~~~~~~
> tools/hciattach.c:887:8: warning: Although the value stored to 'n' is use=
d in the enclosing expression, the value is never actually read from 'n' [d=
eadcode.DeadStores]
>   887 |                 if ((n =3D read_hci_event(fd, resp, 10)) < 0) {
>       |                      ^   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> tools/hciattach.c:909:7: warning: Although the value stored to 'n' is use=
d in the enclosing expression, the value is never actually read from 'n' [d=
eadcode.DeadStores]
>   909 |         if ((n =3D read_hci_event(fd, resp, 4)) < 0) {
>       |              ^   ~~~~~~~~~~~~~~~~~~~~~~~~~~~
> tools/hciattach.c:930:7: warning: Although the value stored to 'n' is use=
d in the enclosing expression, the value is never actually read from 'n' [d=
eadcode.DeadStores]
>   930 |         if ((n =3D read_hci_event(fd, resp, 4)) < 0) {
>       |              ^   ~~~~~~~~~~~~~~~~~~~~~~~~~~~
> tools/hciattach.c:974:7: warning: Although the value stored to 'n' is use=
d in the enclosing expression, the value is never actually read from 'n' [d=
eadcode.DeadStores]
>   974 |         if ((n =3D read_hci_event(fd, resp, 6)) < 0) {
>       |              ^   ~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 6 warnings generated.
> src/shared/rap.c:3936:30: warning: Assigned value is uninitialized [core.=
uninitialized.Assign]
>  3936 |                         out->tone_pct[k].i_sample =3D tone_pct_i[=
k];
>       |                                                   ^ ~~~~~~~~~~~~~
> src/shared/rap.c:4981:13: warning: Use of memory after it is freed [unix.=
Malloc]
>  4981 |         attached =3D queue_find(sessions, NULL, rap);
>       |                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 2 warnings generated.
> tools/hciattach_ath3k.c:530:9: warning: File position of the stream might=
 be 'indeterminate' after a failed operation. Can cause undefined behavior =
[unix.Stream]
>   530 |                         if (!fgets(byte, 3, stream))
>       |                              ^~~~~~~~~~~~~~~~~~~~~~
> tools/hciattach_ath3k.c:530:9: warning: Read function called when stream =
is in EOF state. Function has no effect [unix.Stream]
>   530 |                         if (!fgets(byte, 3, stream))
>       |                              ^~~~~~~~~~~~~~~~~~~~~~
> 2 warnings generated.
> src/oui.c:50:2: warning: Value stored to 'hwdb' is never read [deadcode.D=
eadStores]
>    50 |         hwdb =3D udev_hwdb_unref(hwdb);
>       |         ^      ~~~~~~~~~~~~~~~~~~~~~
> src/oui.c:53:2: warning: Value stored to 'udev' is never read [deadcode.D=
eadStores]
>    53 |         udev =3D udev_unref(udev);
>       |         ^      ~~~~~~~~~~~~~~~~
> 2 warnings generated.
> src/shared/bap.c:1683:8: warning: Use of memory after it is freed [unix.M=
alloc]
>  1683 |         bap =3D bt_bap_ref_safe(bap);
>       |               ^~~~~~~~~~~~~~~~~~~~
> 1 warning generated.
> tools/rfcomm.c:234:3: warning: Value stored to 'i' is never read [deadcod=
e.DeadStores]
>   234 |                 i =3D execvp(cmdargv[0], cmdargv);
>       |                 ^   ~~~~~~~~~~~~~~~~~~~~~~~~~~~
> tools/rfcomm.c:234:7: warning: Null pointer passed to 1st parameter expec=
ting 'nonnull' [core.NonNullParamChecker]
>   234 |                 i =3D execvp(cmdargv[0], cmdargv);
>       |                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~
> tools/rfcomm.c:354:8: warning: Although the value stored to 'fd' is used =
in the enclosing expression, the value is never actually read from 'fd' [de=
adcode.DeadStores]
>   354 |                 if ((fd =3D open(devname, O_RDONLY | O_NOCTTY)) <=
 0) {
>       |                      ^    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> tools/rfcomm.c:473:6: warning: The 1st argument to 'getsockname' is -1 bu=
t should be >=3D 0 [unix.StdCLibraryFunctions]
>   473 |         if (getsockname(nsk, (struct sockaddr *)&laddr, &alen) < =
0) {
>       |             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> tools/rfcomm.c:497:14: warning: Assigned value is uninitialized [core.uni=
nitialized.Assign]
>   497 |         req.channel =3D raddr.rc_channel;
>       |                     ^ ~~~~~~~~~~~~~~~~
> tools/rfcomm.c:515:8: warning: Although the value stored to 'fd' is used =
in the enclosing expression, the value is never actually read from 'fd' [de=
adcode.DeadStores]
>   515 |                 if ((fd =3D open(devname, O_RDONLY | O_NOCTTY)) <=
 0) {
>       |                      ^    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 6 warnings generated.
> tools/ciptool.c:351:7: warning: 5th function call argument is an uninitia=
lized value [core.CallAndMessage]
>   351 |         sk =3D do_connect(ctl, dev_id, &src, &dst, psm, (1 << CMT=
P_LOOPBACK));
>       |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~=
~~~~~~~~~~
> 1 warning generated.
> tools/sdptool.c:941:26: warning: Result of 'malloc' is converted to a poi=
nter of type 'uint32_t', which is incompatible with sizeof operand type 'in=
t' [unix.MallocSizeof]
>   941 |                         uint32_t *value_int =3D malloc(sizeof(int=
));
>       |                         ~~~~~~~~~~            ^~~~~~ ~~~~~~~~~~~
> tools/sdptool.c:980:4: warning: 1st function call argument is an uninitia=
lized value [core.CallAndMessage]
>   980 |                         free(allocArray[i]);
>       |                         ^~~~~~~~~~~~~~~~~~~
> tools/sdptool.c:3777:2: warning: Potential leak of memory pointed to by '=
si.name' [unix.Malloc]
>  3777 |         return add_service(0, &si);
>       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~
> tools/sdptool.c:4112:4: warning: Potential leak of memory pointed to by '=
context.svc' [unix.Malloc]
>  4112 |                         return -1;
>       |                         ^~~~~~~~~
> 4 warnings generated.
> src/sdp-xml.c:129:10: warning: Assigned value is uninitialized [core.unin=
itialized.Assign]
>   129 |                 buf[1] =3D data[i + 1];
>       |                        ^ ~~~~~~~~~~~
> src/sdp-xml.c:309:11: warning: Assigned value is uninitialized [core.unin=
itialized.Assign]
>   309 |                         buf[1] =3D data[i + 1];
>       |                                ^ ~~~~~~~~~~~
> src/sdp-xml.c:347:11: warning: Assigned value is uninitialized [core.unin=
itialized.Assign]
>   347 |                         buf[1] =3D data[i + 1];
>       |                                ^ ~~~~~~~~~~~
> 3 warnings generated.
> tools/rfcomm-tester.c:526:6: warning: The 1st argument to 'bind' is -1 bu=
t should be >=3D 0 [unix.StdCLibraryFunctions]
>   526 |         if (bind(sk, (struct sockaddr *) &addr, sizeof(addr)) < 0=
) {
>       |             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> tools/rfcomm-tester.c:544:8: warning: The 1st argument to 'connect' is -1=
 but should be >=3D 0 [unix.StdCLibraryFunctions]
>   544 |         err =3D connect(sk, (struct sockaddr *) &addr, sizeof(add=
r));
>       |               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~=
~
> 2 warnings generated.
> tools/avtest.c:243:5: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   243 |                                 len =3D write(sk, buf, 3);
>       |                                 ^     ~~~~~~~~~~~~~~~~~
> tools/avtest.c:253:5: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   253 |                                 len =3D write(sk, buf, 4);
>       |                                 ^     ~~~~~~~~~~~~~~~~~
> tools/avtest.c:262:5: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   262 |                                 len =3D write(sk, buf, 3);
>       |                                 ^     ~~~~~~~~~~~~~~~~~
> tools/avtest.c:276:5: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   276 |                                 len =3D write(sk, buf,
>       |                                 ^     ~~~~~~~~~~~~~~
>   277 |                                                 3 + sizeof(media_=
transport));
>       |                                                 ~~~~~~~~~~~~~~~~~=
~~~~~~~~~~~
> tools/avtest.c:283:5: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   283 |                                 len =3D write(sk, buf,
>       |                                 ^     ~~~~~~~~~~~~~~
>   284 |                                                 1 + media_transpo=
rt_size);
>       |                                                 ~~~~~~~~~~~~~~~~~=
~~~~~~~~
> tools/avtest.c:290:5: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   290 |                                 len =3D write(sk, buf,
>       |                                 ^     ~~~~~~~~~~~~~~
>   291 |                                                 1 + media_transpo=
rt_size);
>       |                                                 ~~~~~~~~~~~~~~~~~=
~~~~~~~~
> tools/avtest.c:297:5: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   297 |                                 len =3D write(sk, buf,
>       |                                 ^     ~~~~~~~~~~~~~~
>   298 |                                                 2 + media_transpo=
rt_size);
>       |                                                 ~~~~~~~~~~~~~~~~~=
~~~~~~~~
> tools/avtest.c:309:5: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   309 |                                 len =3D write(sk, buf, 4);
>       |                                 ^     ~~~~~~~~~~~~~~~~~
> tools/avtest.c:313:5: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   313 |                                 len =3D write(sk, buf, 2);
>       |                                 ^     ~~~~~~~~~~~~~~~~~
> tools/avtest.c:322:5: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   322 |                                 len =3D write(sk, buf, 3);
>       |                                 ^     ~~~~~~~~~~~~~~~~~
> tools/avtest.c:326:5: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   326 |                                 len =3D write(sk, buf, 2);
>       |                                 ^     ~~~~~~~~~~~~~~~~~
> tools/avtest.c:335:5: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   335 |                                 len =3D write(sk, buf, 3);
>       |                                 ^     ~~~~~~~~~~~~~~~~~
> tools/avtest.c:342:5: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   342 |                                 len =3D write(sk, buf, 2);
>       |                                 ^     ~~~~~~~~~~~~~~~~~
> tools/avtest.c:364:5: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   364 |                                 len =3D write(sk, buf, 4);
>       |                                 ^     ~~~~~~~~~~~~~~~~~
> tools/avtest.c:368:5: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   368 |                                 len =3D write(sk, buf, 2);
>       |                                 ^     ~~~~~~~~~~~~~~~~~
> tools/avtest.c:377:5: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   377 |                                 len =3D write(sk, buf, 3);
>       |                                 ^     ~~~~~~~~~~~~~~~~~
> tools/avtest.c:381:5: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   381 |                                 len =3D write(sk, buf, 2);
>       |                                 ^     ~~~~~~~~~~~~~~~~~
> tools/avtest.c:394:5: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   394 |                                 len =3D write(sk, buf, 4);
>       |                                 ^     ~~~~~~~~~~~~~~~~~
> tools/avtest.c:398:5: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   398 |                                 len =3D write(sk, buf, 2);
>       |                                 ^     ~~~~~~~~~~~~~~~~~
> tools/avtest.c:405:4: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   405 |                         len =3D write(sk, buf, 2);
>       |                         ^     ~~~~~~~~~~~~~~~~~
> tools/avtest.c:415:4: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   415 |                         len =3D write(sk, buf, 2);
>       |                         ^     ~~~~~~~~~~~~~~~~~
> tools/avtest.c:580:3: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   580 |                 len =3D write(sk, buf, 2);
>       |                 ^     ~~~~~~~~~~~~~~~~~
> tools/avtest.c:588:3: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   588 |                 len =3D write(sk, buf, invalid ? 2 : 3);
>       |                 ^     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> tools/avtest.c:602:3: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   602 |                 len =3D write(sk, buf, 4 + media_transport_size);
>       |                 ^     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> tools/avtest.c:615:3: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   615 |                 len =3D write(sk, buf, 3);
>       |                 ^     ~~~~~~~~~~~~~~~~~
> tools/avtest.c:625:3: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   625 |                 len =3D write(sk, buf, 3);
>       |                 ^     ~~~~~~~~~~~~~~~~~
> tools/avtest.c:637:3: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   637 |                 len =3D write(sk, buf, 3);
>       |                 ^     ~~~~~~~~~~~~~~~~~
> tools/avtest.c:652:3: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   652 |                 len =3D write(sk, buf, 3);
>       |                 ^     ~~~~~~~~~~~~~~~~~
> tools/avtest.c:664:3: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   664 |                 len =3D write(sk, buf, 3);
>       |                 ^     ~~~~~~~~~~~~~~~~~
> tools/avtest.c:673:3: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   673 |                 len =3D write(sk, buf, 3);
>       |                 ^     ~~~~~~~~~~~~~~~~~
> tools/avtest.c:680:3: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   680 |                 len =3D write(sk, buf, 2);
>       |                 ^     ~~~~~~~~~~~~~~~~~
> tools/avtest.c:716:2: warning: Value stored to 'len' is never read [deadc=
ode.DeadStores]
>   716 |         len =3D write(sk, buf, AVCTP_HEADER_LENGTH + sizeof(play_=
pressed));
>       |         ^     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~=
~~~~~~~
> 32 warnings generated.
> tools/create-image.c:76:3: warning: Value stored to 'fd' is never read [d=
eadcode.DeadStores]
>    76 |                 fd =3D -1;
>       |                 ^    ~~
> tools/create-image.c:84:3: warning: Value stored to 'fd' is never read [d=
eadcode.DeadStores]
>    84 |                 fd =3D -1;
>       |                 ^    ~~
> tools/create-image.c:92:3: warning: Value stored to 'fd' is never read [d=
eadcode.DeadStores]
>    92 |                 fd =3D -1;
>       |                 ^    ~~
> tools/create-image.c:105:2: warning: Value stored to 'fd' is never read [=
deadcode.DeadStores]
>   105 |         fd =3D -1;
>       |         ^    ~~
> tools/create-image.c:108:2: warning: Null pointer passed to 1st parameter=
 expecting 'nonnull' [core.NonNullParamChecker]
>   108 |         fprintf(fp, HDR_FMT, HDR_MAGIC, ino, mode, 0, 0, 1, 0,
>       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>   109 |                 (uintmax_t) st.st_size, 0, 0, 0, 0, namelen + 1, =
0, name);
>       |                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~=
~~~~~~~~
> tools/create-image.c:188:2: warning: Null pointer passed to 1st parameter=
 expecting 'nonnull' [core.NonNullParamChecker]
>   188 |         fclose(fp);
>       |         ^~~~~~~~~~
> 6 warnings generated.
> tools/btgatt-server.c:1204:2: warning: Value stored to 'argv' is never re=
ad [deadcode.DeadStores]
>  1204 |         argv -=3D optind;
>       |         ^       ~~~~~~
> 1 warning generated.
> tools/btgatt-client.c:1822:2: warning: Value stored to 'argv' is never re=
ad [deadcode.DeadStores]
>  1822 |         argv +=3D optind;
>       |         ^       ~~~~~~
> 1 warning generated.
> tools/check-selftest.c:42:3: warning: Value stored to 'ptr' is never read=
 [deadcode.DeadStores]
>    42 |                 ptr =3D fgets(result, sizeof(result), fp);
>       |                 ^     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 1 warning generated.
> tools/gatt-service.c:294:2: warning: 2nd function call argument is an uni=
nitialized value [core.CallAndMessage]
>   294 |         chr_write(chr, value, len);
>       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~
> 1 warning generated.
> In file included from tools/obex-server-tool.c:17:
> In file included from /usr/include/fcntl.h:342:
> /usr/include/x86_64-linux-gnu/bits/fcntl2.h:76:10: warning: Null pointer =
passed to 1st parameter expecting 'nonnull' [core.NonNullParamChecker]
>    76 |   return __open_alias (__path, __oflag, __mode);
>       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 1 warning generated.
> client/btpclient/btpclientctl.c:402:3: warning: Value stored to 'bit' is =
never read [deadcode.DeadStores]
>   402 |                 bit =3D 0;
>       |                 ^     ~
> client/btpclient/btpclientctl.c:1655:2: warning: Null pointer passed to 2=
nd parameter expecting 'nonnull' [core.NonNullParamChecker]
>  1655 |         memcpy(cp->data, ad_data, ad_len);
>       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 2 warnings generated.
> src/sdp-client.c:353:14: warning: Access to field 'cb' results in a deref=
erence of a null pointer [core.NullDereference]
>   353 |         (*ctxt)->cb =3D cb;
>       |         ~~~~~~~~~~~~^~~~
> 1 warning generated.
> src/sdpd-request.c:209:13: warning: Result of 'malloc' is converted to a =
pointer of type 'char', which is incompatible with sizeof operand type 'uin=
t16_t' [unix.MallocSizeof]
>   209 |                                 pElem =3D malloc(sizeof(uint16_t)=
);
>       |                                         ^~~~~~ ~~~~~~~~~~~~~~~~
> src/sdpd-request.c:237:13: warning: Result of 'malloc' is converted to a =
pointer of type 'char', which is incompatible with sizeof operand type 'uin=
t32_t' [unix.MallocSizeof]
>   237 |                                 pElem =3D malloc(sizeof(uint32_t)=
);
>       |                                         ^~~~~~ ~~~~~~~~~~~~~~~~
> 2 warnings generated.
> src/gatt-client.c:1572:2: warning: Use of memory after it is freed [unix.=
Malloc]
>  1572 |         notify_client_unref(client);
>       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~
> 1 warning generated.
> src/sdp-xml.c:129:10: warning: Assigned value is uninitialized [core.unin=
itialized.Assign]
>   129 |                 buf[1] =3D data[i + 1];
>       |                        ^ ~~~~~~~~~~~
> src/sdp-xml.c:309:11: warning: Assigned value is uninitialized [core.unin=
itialized.Assign]
>   309 |                         buf[1] =3D data[i + 1];
>       |                                ^ ~~~~~~~~~~~
> src/sdp-xml.c:347:11: warning: Assigned value is uninitialized [core.unin=
itialized.Assign]
>   347 |                         buf[1] =3D data[i + 1];
>       |                                ^ ~~~~~~~~~~~
> 3 warnings generated.
> unit/avdtp.c:756:25: warning: Use of memory after it is freed [unix.Mallo=
c]
>   756 |                 session->prio_queue =3D g_slist_remove(session->p=
rio_queue, req);
>       |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~=
~~~~~~~~~~~~~
> unit/avdtp.c:763:24: warning: Use of memory after it is freed [unix.Mallo=
c]
>   763 |                 session->req_queue =3D g_slist_remove(session->re=
q_queue, req);
>       |                                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~=
~~~~~~~~~~~
> 2 warnings generated.
> unit/avrcp-lib.c:1968:3: warning: 1st function call argument is an uninit=
ialized value [core.CallAndMessage]
>  1968 |                 g_free(text[i]);
>       |                 ^~~~~~~~~~~~~~~
> unit/avrcp-lib.c:3510:4: warning: Address of stack memory associated with=
 local variable 'val' is still referred to by the caller variable 'iov' upo=
n returning to the caller.  This will be a dangling reference [core.StackAd=
dressEscape]
>  3503 |         struct media_item val[AVRCP_MEDIA_ATTRIBUTE_LAST];
>       |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>  3504 |
>  3505 |         for (i =3D 0; i < number; i++) {
>  3506 |                 uint16_t len =3D 0;
>  3507 |
>  3508 |                 if (attrs[i] > AVRCP_MEDIA_ATTRIBUTE_LAST ||
>  3509 |                                 attrs[i] =3D=3D AVRCP_MEDIA_ATTRI=
BUTE_ILLEGAL)
>  3510 |                         return false;
>       |                         ^~~~~~~~~~~~
> unit/avrcp-lib.c:3526:2: warning: Address of stack memory associated with=
 local variable 'val' is still referred to by the caller variable 'iov' upo=
n returning to the caller.  This will be a dangling reference [core.StackAd=
dressEscape]
>  3503 |         return true;
>       |         ^~~~~~~~~~~
> 3 warnings generated.
> unit/test-asha.c:227:3: warning: Use of memory after it is freed [unix.Ma=
lloc]
>   227 |                 bt_asha_free(old);
>       |                 ^~~~~~~~~~~~~~~~~
> 1 warning generated.
> unit/test-util.c:33:8: warning: Potential leak of memory pointed to by 'p=
1' [unix.Malloc]
>    33 |         p2[0] =3D 1;
>       |         ~~~~~~^~~
> unit/test-util.c:36:3: warning: Potential leak of memory pointed to by 'p=
2' [unix.Malloc]
>    36 |                 _cleanup_free_ uint8_t *data =3D NULL;
>       |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
> ./src/shared/util.h:134:24: note: expanded from macro '_cleanup_free_'
>   134 | #define _cleanup_free_ _cleanup_(freep)
>       |                        ^
> ./src/shared/util.h:132:22: note: expanded from macro '_cleanup_'
>   132 | #define _cleanup_(f) __attribute__((cleanup(f)))
>       |                      ^
> unit/test-util.c:42:3: warning: Potential leak of memory pointed to by 'd=
ata' [unix.Malloc]
>    42 |                 assert(is_null_too =3D=3D NULL);
>       |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~
> /usr/include/assert.h:170:11: note: expanded from macro 'assert'
>   170 |   ((void) sizeof ((expr) ? 1 : 0), __extension__ ({              =
       \
>       |           ^~~~~~~~~~~~~~~~~~~~~~~
> 3 warnings generated.
> profiles/audio/media.c:1152:7: warning: Use of memory after it is freed [=
unix.Malloc]
>  1152 |                 if (req->cb !=3D pac_select_cb) {
>       |                     ^~~~~~~
> 1 warning generated.
> profiles/audio/avctp.c:1589:3: warning: Use of memory after it is freed [=
unix.Malloc]
>  1589 |                 avctp_disconnected(server->sessions->data);
>       |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 1 warning generated.
> profiles/audio/a2dp.c:442:8: warning: Use of memory after it is freed [un=
ix.Malloc]
>   442 |                 if (!cb->resume_cb)
>       |                      ^~~~~~~~~~~~~
> profiles/audio/a2dp.c:3450:20: warning: Access to field 'starting' result=
s in a dereference of a null pointer (loaded from variable 'stream') [core.=
NullDereference]
>  3450 |                 stream->starting =3D TRUE;
>       |                 ~~~~~~           ^
> profiles/audio/a2dp.c:3453:8: warning: Access to field 'suspending' resul=
ts in a dereference of a null pointer (loaded from variable 'stream') [core=
.NullDereference]
>  3453 |                 if (!stream->suspending && stream->suspend_timer)=
 {
>       |                      ^~~~~~~~~~~~~~~~~~
> profiles/audio/a2dp.c:3513:22: warning: Access to field 'suspending' resu=
lts in a dereference of a null pointer (loaded from variable 'stream') [cor=
e.NullDereference]
>  3513 |                 stream->suspending =3D TRUE;
>       |                 ~~~~~~             ^
> 4 warnings generated.
> profiles/audio/avdtp.c:896:25: warning: Use of memory after it is freed [=
unix.Malloc]
>   896 |                 session->prio_queue =3D g_slist_remove(session->p=
rio_queue, req);
>       |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~=
~~~~~~~~~~~~~
> profiles/audio/avdtp.c:903:24: warning: Use of memory after it is freed [=
unix.Malloc]
>   903 |                 session->req_queue =3D g_slist_remove(session->re=
q_queue, req);
>       |                                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~=
~~~~~~~~~~~
> 2 warnings generated.
> profiles/audio/avrcp.c:1946:2: warning: Value stored to 'operands' is nev=
er read [deadcode.DeadStores]
>  1946 |         operands +=3D sizeof(*pdu);
>       |         ^           ~~~~~~~~~~~~
> 1 warning generated.
> profiles/audio/hfp-hf.c:1368:3: warning: Use of memory after it is freed =
[unix.Malloc]
>  1368 |                 sco_connect_complete(dev->pending_connect, -EIO);
>       |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> profiles/audio/hfp-hf.c:1516:4: warning: Use of memory after it is freed =
[unix.Malloc]
>  1516 |                         connect_data_unref(connect_data);
>       |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 2 warnings generated.
> src/sdpd-request.c:209:13: warning: Result of 'malloc' is converted to a =
pointer of type 'char', which is incompatible with sizeof operand type 'uin=
t16_t' [unix.MallocSizeof]
>   209 |                                 pElem =3D malloc(sizeof(uint16_t)=
);
>       |                                         ^~~~~~ ~~~~~~~~~~~~~~~~
> src/sdpd-request.c:237:13: warning: Result of 'malloc' is converted to a =
pointer of type 'char', which is incompatible with sizeof operand type 'uin=
t32_t' [unix.MallocSizeof]
>   237 |                                 pElem =3D malloc(sizeof(uint32_t)=
);
>       |                                         ^~~~~~ ~~~~~~~~~~~~~~~~
> 2 warnings generated.
> src/sdp-client.c:353:14: warning: Access to field 'cb' results in a deref=
erence of a null pointer [core.NullDereference]
>   353 |         (*ctxt)->cb =3D cb;
>       |         ~~~~~~~~~~~~^~~~
> 1 warning generated.
> src/sdp-xml.c:129:10: warning: Assigned value is uninitialized [core.unin=
itialized.Assign]
>   129 |                 buf[1] =3D data[i + 1];
>       |                        ^ ~~~~~~~~~~~
> src/sdp-xml.c:309:11: warning: Assigned value is uninitialized [core.unin=
itialized.Assign]
>   309 |                         buf[1] =3D data[i + 1];
>       |                                ^ ~~~~~~~~~~~
> src/sdp-xml.c:347:11: warning: Assigned value is uninitialized [core.unin=
itialized.Assign]
>   347 |                         buf[1] =3D data[i + 1];
>       |                                ^ ~~~~~~~~~~~
> 3 warnings generated.
> src/gatt-client.c:1572:2: warning: Use of memory after it is freed [unix.=
Malloc]
>  1572 |         notify_client_unref(client);
>       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~
> 1 warning generated.
> gobex/gobex-transfer.c:424:7: warning: Use of memory after it is freed [u=
nix.Malloc]
>   424 |         if (!g_slist_find(transfers, transfer))
>       |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 1 warning generated.
> mesh/main.c:162:3: warning: Value stored to 'optarg' is never read [deadc=
ode.DeadStores]
>   162 |                 optarg +=3D strlen("auto");
>       |                 ^         ~~~~~~~~~~~~~~
> 1 warning generated.
> lib/bluetooth/hci.c:93:4: warning: Value stored to 'ptr' is never read [d=
eadcode.DeadStores]
>    93 |                         ptr +=3D sprintf(ptr, "%s", m->str);
>       |                         ^      ~~~~~~~~~~~~~~~~~~~~~~~~~~
> 1 warning generated.
> gdbus/watch.c:226:3: warning: Attempt to free released memory [unix.Mallo=
c]
>   226 |                 g_free(l->data);
>       |                 ^~~~~~~~~~~~~~~
> 1 warning generated.
> lib/bluetooth/sdp.c:509:17: warning: Dereference of undefined pointer val=
ue [core.NullDereference]
>   509 |                 uint8_t dtd =3D *(uint8_t *) dtds[i];
>       |                               ^~~~~~~~~~~~~~~~~~~~
> lib/bluetooth/sdp.c:1901:26: warning: Potential leak of memory pointed to=
 by 'ap' [unix.Malloc]
>  1901 |         for (; pdlist; pdlist =3D pdlist->next) {
>       |                                 ^~~~~~
> lib/bluetooth/sdp.c:1915:6: warning: Potential leak of memory pointed to =
by 'pds' [unix.Malloc]
>  1915 |                 ap =3D sdp_list_append(ap, pds);
>       |                 ~~~^~~~~~~~~~~~~~~~~~~~~~~~~~
> lib/bluetooth/sdp.c:1960:10: warning: Potential leak of memory pointed to=
 by 'u' [unix.Malloc]
>  1960 |                         *seqp =3D sdp_list_append(*seqp, u);
>       |                         ~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~
> lib/bluetooth/sdp.c:2065:4: warning: Potential leak of memory pointed to =
by 'lang' [unix.Malloc]
>  2065 |                         sdp_list_free(*langSeq, free);
>       |                         ^~~~~~~~~~~~~
> lib/bluetooth/sdp.c:2154:9: warning: Potential leak of memory pointed to =
by 'profDesc' [unix.Malloc]
>  2154 |         return 0;
>       |                ^
> lib/bluetooth/sdp.c:3286:8: warning: Potential leak of memory pointed to =
by 'pSvcRec' [unix.Malloc]
>  3286 |                 pSeq =3D sdp_list_append(pSeq, pSvcRec);
>       |                 ~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> lib/bluetooth/sdp.c:3287:9: warning: Potential leak of memory pointed to =
by 'pSeq' [unix.Malloc]
>  3287 |                 pdata +=3D sizeof(uint32_t);
>       |                 ~~~~~~^~~~~~~~~~~~~~~~~~~
> lib/bluetooth/sdp.c:4623:13: warning: Potential leak of memory pointed to=
 by 'rec_list' [unix.Malloc]
>  4623 |                         } while (scanned < attr_list_len && pdata=
_len > 0);
>       |                                  ^~~~~~~
> lib/bluetooth/sdp.c:4923:40: warning: Potential leak of memory pointed to=
 by 'tseq' [unix.Malloc]
>  4923 |         for (d =3D sdpdata->val.dataseq; d; d =3D d->next) {
>       |                                               ^
> lib/bluetooth/sdp.c:4962:8: warning: Potential leak of memory pointed to =
by 'subseq' [unix.Malloc]
>  4962 |                 tseq =3D sdp_list_append(tseq, subseq);
>       |                 ~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 11 warnings generated.
> src/shared/gatt-client.c:704:2: warning: Use of memory after it is freed =
[unix.Malloc]
>   704 |         discovery_op_complete(op, false, att_ecode);
>       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> src/shared/gatt-client.c:1111:2: warning: Use of memory after it is freed=
 [unix.Malloc]
>  1111 |         discovery_op_complete(op, success, att_ecode);
>       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> src/shared/gatt-client.c:1311:2: warning: Use of memory after it is freed=
 [unix.Malloc]
>  1311 |         discovery_op_complete(op, success, att_ecode);
>       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> src/shared/gatt-client.c:1376:2: warning: Use of memory after it is freed=
 [unix.Malloc]
>  1376 |         discovery_op_complete(op, success, att_ecode);
>       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> src/shared/gatt-client.c:1739:56: warning: Use of memory after it is free=
d [unix.Malloc]
>  1739 |         notify_data->chrc->ccc_write_id =3D notify_data->att_id =
=3D att_id;
>       |                                           ~~~~~~~~~~~~~~~~~~~ ^
> src/shared/gatt-client.c:3463:2: warning: Use of memory after it is freed=
 [unix.Malloc]
>  3463 |         complete_write_long_op(req, success, 0, false);
>       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> src/shared/gatt-client.c:3485:2: warning: Use of memory after it is freed=
 [unix.Malloc]
>  3485 |         request_unref(req);
>       |         ^~~~~~~~~~~~~~~~~~
> 7 warnings generated.
> src/shared/rap.c:3936:30: warning: Assigned value is uninitialized [core.=
uninitialized.Assign]
>  3936 |                         out->tone_pct[k].i_sample =3D tone_pct_i[=
k];
>       |                                                   ^ ~~~~~~~~~~~~~
> src/shared/rap.c:4981:13: warning: Use of memory after it is freed [unix.=
Malloc]
>  4981 |         attached =3D queue_find(sessions, NULL, rap);
>       |                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 2 warnings generated.
> src/shared/bap.c:1683:8: warning: Use of memory after it is freed [unix.M=
alloc]
>  1683 |         bap =3D bt_bap_ref_safe(bap);
>       |               ^~~~~~~~~~~~~~~~~~~~
> 1 warning generated.
> monitor/l2cap.c:2130:4: warning: Value stored to 'data' is never read [de=
adcode.DeadStores]
>  2130 |                         data +=3D len;
>       |                         ^       ~~~
> monitor/l2cap.c:2131:4: warning: Value stored to 'size' is never read [de=
adcode.DeadStores]
>  2131 |                         size -=3D len;
>       |                         ^       ~~~
> 2 warnings generated.
> monitor/hwdb.c:59:2: warning: Value stored to 'hwdb' is never read [deadc=
ode.DeadStores]
>    59 |         hwdb =3D udev_hwdb_unref(hwdb);
>       |         ^      ~~~~~~~~~~~~~~~~~~~~~
> monitor/hwdb.c:64:2: warning: Value stored to 'udev' is never read [deadc=
ode.DeadStores]
>    64 |         udev =3D udev_unref(udev);
>       |         ^      ~~~~~~~~~~~~~~~~
> monitor/hwdb.c:106:2: warning: Value stored to 'hwdb' is never read [dead=
code.DeadStores]
>   106 |         hwdb =3D udev_hwdb_unref(hwdb);
>       |         ^      ~~~~~~~~~~~~~~~~~~~~~
> monitor/hwdb.c:111:2: warning: Value stored to 'udev' is never read [dead=
code.DeadStores]
>   111 |         udev =3D udev_unref(udev);
>       |         ^      ~~~~~~~~~~~~~~~~
> 4 warnings generated.
> tools/meshctl.c:326:19: warning: Access to field 'mesh_devices' results i=
n a dereference of a null pointer (loaded from variable 'default_ctrl') [co=
re.NullDereference]
>   326 |         g_list_free_full(default_ctrl->mesh_devices, g_free);
>       |                          ^~~~~~~~~~~~~~~~~~~~~~~~~~
> tools/meshctl.c:762:2: warning: 2nd function call argument is an uninitia=
lized value [core.CallAndMessage]
>   762 |         bt_shell_printf("Attempting to disconnect from %s\n", add=
r);
>       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~=
~~
> tools/meshctl.c:1957:2: warning: Value stored to 'len' is never read [dea=
dcode.DeadStores]
>  1957 |         len =3D len + extra + strlen("local_node.json");
>       |         ^     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 3 warnings generated.
> In file included from tools/mesh-gatt/crypto.c:32:
> ./src/shared/util.h:298:9: warning: 1st function call argument is an unin=
itialized value [core.CallAndMessage]
>   298 |         return be32_to_cpu(get_unaligned((const uint32_t *) ptr))=
;
>       |                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> ./src/shared/util.h:41:26: note: expanded from macro 'be32_to_cpu'
>    41 | #define be32_to_cpu(val) bswap_32(val)
>       |                          ^~~~~~~~~~~~~
> /usr/include/byteswap.h:35:21: note: expanded from macro 'bswap_32'
>    35 | #define bswap_32(x) __bswap_32 (x)
>       |                     ^~~~~~~~~~~~~~
> In file included from tools/mesh-gatt/crypto.c:32:
> ./src/shared/util.h:308:9: warning: 1st function call argument is an unin=
itialized value [core.CallAndMessage]
>   308 |         return be64_to_cpu(get_unaligned((const uint64_t *) ptr))=
;
>       |                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> ./src/shared/util.h:42:26: note: expanded from macro 'be64_to_cpu'
>    42 | #define be64_to_cpu(val) bswap_64(val)
>       |                          ^~~~~~~~~~~~~
> /usr/include/byteswap.h:38:21: note: expanded from macro 'bswap_64'
>    38 | #define bswap_64(x) __bswap_64 (x)
>       |                     ^~~~~~~~~~~~~~
> 2 warnings generated.
> monitor/packet.c:19324:14: warning: Value stored to 'desc' during its ini=
tialization is never read [deadcode.DeadStores]
>  19324 |         const char *desc =3D default_system_config(type);
>        |                     ^~~~   ~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 1 warning generated.
> ell/cipher.c:132:20: warning: The 4th argument to 'setsockopt' is NULL bu=
t should not be NULL [unix.StdCLibraryFunctions]
>   132 |         if (tag_length && setsockopt(sk, SOL_ALG, ALG_SET_AEAD_AU=
THSIZE, NULL,
>       |                           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~=
~~~~~~~~~~~~~
>   133 |                                         tag_length)) {
>       |                                         ~~~~~~~~~~~
> 1 warning generated.
> ell/pem.c:304:11: warning: 1st function call argument is an uninitialized=
 value [core.CallAndMessage]
>   304 |         result =3D pem_load_buffer(file.data, file.st.st_size,
>       |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>   305 |                                         out_type_label, out_len, =
out_headers,
>       |                                         ~~~~~~~~~~~~~~~~~~~~~~~~~=
~~~~~~~~~~~~
>   306 |                                         NULL);
>       |                                         ~~~~~
> ell/pem.c:469:9: warning: 1st function call argument is an uninitialized =
value [core.CallAndMessage]
>   469 |         list =3D l_pem_load_certificate_list_from_data(file.data,
>       |                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>   470 |                                                         file.st.s=
t_size);
>       |                                                         ~~~~~~~~~=
~~~~~~~
> 2 warnings generated.
> ell/cert.c:645:41: warning: Access to field 'asn1_len' results in a deref=
erence of a null pointer (loaded from variable 'cert') [core.NullDereferenc=
e]
>   645 |         key =3D l_key_new(L_KEY_RSA, cert->asn1, cert->asn1_len);
>       |                                                ^~~~~~~~~~~~~~
> 1 warning generated.
> ell/gvariant-util.c:143:18: warning: The left operand of '>' is a garbage=
 value [core.UndefinedBinaryOperatorResult]
>   143 |                         if (alignment > max_alignment)
>       |                             ~~~~~~~~~ ^
> ell/gvariant-util.c:456:5: warning: Dereference of null pointer [core.Nul=
lDereference]
>   456 |                         !children[0].fixed_size) {
>       |                          ^~~~~~~~~~~~~~~~~~~~~~
> 2 warnings generated.
> emulator/serial.c:150:2: warning: Assigned value is uninitialized [core.u=
ninitialized.Assign]
>   150 |         enum btdev_type uninitialized_var(type);
>       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> emulator/serial.c:150:36: warning: Value stored to 'type' during its init=
ialization is never read [deadcode.DeadStores]
>   150 |         enum btdev_type uninitialized_var(type);
>       |                                           ^~~~
> emulator/serial.c:36:30: note: expanded from macro 'uninitialized_var'
>    36 | #define uninitialized_var(x) x =3D x
>       |                              ^   ~
> emulator/serial.c:213:2: warning: Assigned value is uninitialized [core.u=
ninitialized.Assign]
>   213 |         enum btdev_type uninitialized_var(dev_type);
>       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> emulator/serial.c:213:36: warning: Value stored to 'dev_type' during its =
initialization is never read [deadcode.DeadStores]
>   213 |         enum btdev_type uninitialized_var(dev_type);
>       |                                           ^~~~~~~~
> emulator/serial.c:36:30: note: expanded from macro 'uninitialized_var'
>    36 | #define uninitialized_var(x) x =3D x
>       |                              ^   ~
> 4 warnings generated.
> emulator/server.c:264:2: warning: Assigned value is uninitialized [core.u=
ninitialized.Assign]
>   264 |         enum btdev_type uninitialized_var(type);
>       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> emulator/server.c:264:36: warning: Value stored to 'type' during its init=
ialization is never read [deadcode.DeadStores]
>   264 |         enum btdev_type uninitialized_var(type);
>       |                                           ^~~~
> emulator/server.c:37:30: note: expanded from macro 'uninitialized_var'
>    37 | #define uninitialized_var(x) x =3D x
>       |                              ^   ~
> 2 warnings generated.
> ell/ecc-external.c:77:11: warning: Assigned value is uninitialized [core.=
uninitialized.Assign]
>    77 |                 dest[i] =3D src[i];
>       |                         ^ ~~~~~~
> ell/ecc-external.c:160:18: warning: The right operand of '-' is a garbage=
 value [core.UndefinedBinaryOperatorResult]
>   160 |                 diff =3D left[i] - right[i] - borrow;
>       |                                ^ ~~~~~~~~
> ell/ecc-external.c:227:14: warning: 2nd function call argument is an unin=
itialized value [core.CallAndMessage]
>   227 |                         product =3D mul_64_64(left[i], right[k - =
i]);
>       |                                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~=
~
> ell/ecc-external.c:408:9: warning: Assigned value is uninitialized [core.=
uninitialized.Assign]
>   408 |         tmp[1] =3D product[3];
>       |                ^ ~~~~~~~~~~
> ell/ecc-external.c:435:22: warning: The left operand of '&' is a garbage =
value [core.UndefinedBinaryOperatorResult]
>   435 |         tmp[1] =3D product[3] & 0xffffffff00000000ull;
>       |                  ~~~~~~~~~~ ^
> ell/ecc-external.c:483:22: warning: The left operand of '&' is a garbage =
value [core.UndefinedBinaryOperatorResult]
>   483 |         tmp[1] =3D product[5] & 0xffffffff00000000ull;
>       |                  ~~~~~~~~~~ ^
> ell/ecc-external.c:688:28: warning: The left operand of '>>' is a garbage=
 value [core.UndefinedBinaryOperatorResult]
>   688 |                 tmp[i] =3D (product[8 + i] >> 9) | (product[9 + i=
] << 55);
>       |                           ~~~~~~~~~~~~~~ ^
> 7 warnings generated.
> emulator/b1ee.c:258:3: warning: Potential leak of memory pointed to by 's=
erver_port' [unix.Malloc]
>   258 |                 int opt;
>       |                 ^~~~~~~
> emulator/b1ee.c:258:3: warning: Potential leak of memory pointed to by 's=
niffer_port' [unix.Malloc]
>   258 |                 int opt;
>       |                 ^~~~~~~
> emulator/b1ee.c:289:2: warning: Value stored to 'argc' is never read [dea=
dcode.DeadStores]
>   289 |         argc =3D argc - optind;
>       |         ^      ~~~~~~~~~~~~~
> 3 warnings generated.
> gobex/gobex-transfer.c:424:7: warning: Use of memory after it is freed [u=
nix.Malloc]
>   424 |         if (!g_slist_find(transfers, transfer))
>       |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 1 warning generated.
> plugins/policy.c: In function =E2=80=98policy_avrcp_service=E2=80=99:
> plugins/policy.c:269:17: error: enumeration value =E2=80=98BTD_SERVICE_ST=
ATE_UNAVAILABLE=E2=80=99 not handled in switch [-Werror=3Dswitch-enum]
>   269 |                 switch (btd_service_get_state(service)) {
>       |                 ^~~~~~
> plugins/policy.c:269:17: error: enumeration value =E2=80=98BTD_SERVICE_ST=
ATE_DISCONNECTED=E2=80=99 not handled in switch [-Werror=3Dswitch-enum]
> plugins/policy.c:269:17: error: enumeration value =E2=80=98BTD_SERVICE_ST=
ATE_DISCONNECTING=E2=80=99 not handled in switch [-Werror=3Dswitch-enum]
> cc1: all warnings being treated as errors
> make[1]: *** [Makefile:8752: plugins/bluetoothd-policy.o] Error 1
> make[1]: *** Waiting for unfinished jobs....
> emulator/btdev.c:6997:20: warning: Access to field 'link' results in a de=
reference of a null pointer (loaded from variable 'acl') [core.NullDerefere=
nce]
>  6997 |                 le_past_received(acl->link, pa);
>       |                                  ^~~~~~~~~
> emulator/btdev.c:7097:25: warning: Access to field 'link' results in a de=
reference of a null pointer (loaded from variable 'acl') [core.NullDerefere=
nce]
>  7097 |                 le_past_info_received(acl->link, ea);
>       |                                       ^~~~~~~~~
> emulator/btdev.c:8952:14: warning: Access to field 'handle' results in a =
dereference of a null pointer (loaded from field 'link') [core.NullDerefere=
nce]
>  8952 |         ev.handle =3D cpu_to_le16(conn->link->handle);
>       |                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> ./src/shared/util.h:37:26: note: expanded from macro 'cpu_to_le16'
>    37 | #define cpu_to_le16(val) (val)
>       |                          ^~~~~
> 3 warnings generated.
> make: *** [Makefile:4300: all] Error 2
>
>
> https://github.com/bluez/bluez/pull/3026
>
> ---
> Regards,
> Linux Bluetooth

Appart from the error above Copilot also flagged the following problems:

https://github.com/bluez/bluez/pull/3026#pullrequestreview-6301680750

--=20
Luiz Augusto von Dentz
