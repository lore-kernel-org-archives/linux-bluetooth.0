Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448428;
	b=nBKUtEMP9tocIK232tHipXUROLQbStStlZAZI2uVPpYnbNk5dFRGpPwN3zak2Jx0F6mi
	 opHZ/VkQ52rkVlkVEzIYGvO335MdmXC2WIiJIy9JNQfV/0V5VAe3wZ2E/nyoYVVIl19mi
	 37tkFUPDsXpJ4+98foT2Cb7OvFj3cqOWztpIfppVZGtHS0dKmyUDPtNqS30KtXPuOFyRt
	 umlr2N4FbJm/jS+WIunbiuA7YtINpYCKOivh51R0QUSf2bTfxP5RnK4m/RH+Y3DQpb+iS
	 ZFwMC4zXYkfTYxb6qlD1hNSA/vk/LB33tcf/HYQBR2oW5dBGNEUUX91ngoA3in7+Uhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=FcAUqMJaiWslCXvoH5tyNmqZwZYqnydW/HqUccFG/+A=;
	b=ecZ6Cw11MvWm9EepVK6bMa7F+Q1Ns7be53TRcuTwcmMFtpdVoLtJL+4fnB/ffHaEfOpP
	 syDCnp2UxwcDDKds1RcN7auAPVM27/ENLDAW+oxAhyCV+grEs+BbSaBaYDg4aw/rJ9cWW
	 48Fmd/HD0PImmrT193R5xw0WUp2PXE5m1yPod2M1+qAv8nZ+dKN1JkDDf7WI9Ko9HLMqI
	 oR0EAaBr84uZd7GCIGzWZ22t5jRq1bfrBMLueX7p5ioSDctCo1GgdM5deuX4gAwO9fb3v
	 Z0CVhl/s/2dJIDdKGONlSayQqxjS/JENTSquDiu5QYjEG9gXnc6VbhAV72kCFnwMRjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZJ0EJ+S8;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 857FC606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 19:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 857FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZJ0EJ+S8
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b2f59de176so1583468b3a.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 11:13:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797448428; x=1798053228; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FcAUqMJaiWslCXvoH5tyNmqZwZYqnydW/HqUccFG/+A=;
        b=ZJ0EJ+S8P3c9xIs0HbSbnA8gzX7A7QtOKaM0b3VMmve/IVwMLDxouMc+s9YaB1kGn4
         ul7tc+faYR1pn1zKbky/5oVAKaPzsYDiqa3nd4ep3EyR+uBZwu0tkvVg1SjQvdYktN44
         LZlE0Z1CXiwZYDQVEXN8VWdMIh+v2mG5SPEW5CumcU7/i5wrBD+gjOSsL4bPt2v3rxOS
         b06JdjhT7u8sFrp+vhyr8Wg6VLxVwnn1zXnHk/1aHIurhfy/l8gwP8yi0+QuA1xJdAyO
         wk1Xce+irsGFJy4F6U8tRCBBEnayrszc/3SY/6ZZpqpQ2ZrlwJjp46Dd1KQCvX/XQmki
         lxWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448428; x=1798053228;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FcAUqMJaiWslCXvoH5tyNmqZwZYqnydW/HqUccFG/+A=;
        b=20LvZAzLtrqgQJAarTTIt1W7UcUO5R22sLzrps3N0OgmGwySVp+KV/MiaJcQ6srS25
         qnSsMR0wrzdD2XDM9yupS9NXK50Fw0hSQAgLPE3FfZ6i/gkxUXxDj2bC+AUgHzCSJp1A
         CApH0ZETQb62HfT9eG0zzXu5aadw+nq4Cn5hlbCIuL30LEvJpDTrh2JAaGmBgBUpY+/2
         LjI5LhcqufRqCaY4bI9R/ybZP2HUQLhzGZ9FZFP6hjHILtU2u2O805rYe5b91mIX1mf5
         +jIwR2GMOWTQI3GbsiVew/un9mBVVIeb3gPQOHB9FZR8V0+aoh8qGrw6tCE3uRsVXv85
         LsBQ==
X-Gm-Message-State: AB4q+uHNWbeeQs5dVQIQ/yL3tzo5OUaL+gLQE2j5I+danVIJZY21MDgz
	vOIFlZsYtrqE8rqevV5eryz96b3vFqDhk97dPIcFDr6k5+eEj7CsMWnGUSKcug==
X-Gm-Gg: AZFdTZe9/+pQm1P017+Zc9gwq3xJnMAlTvnaMcSsPJLFmO/2Splat0eCI7SSQfYpVJk
	7k26GUTlP//SkIjQsYkDcNSBwWSqmGgpmyBv6MwnMAVYcCwDvUpp10JRBewQqLALJUqezg645uU
	y5PWs3gnmAjrkR/d3sZKNabjnwn7YRQcf7o9ePgYYqlURBgTmjri8bEEc4LSSSuuqKbOTU/Mezd
	DqRlcgWqVY8j53Ia2EIOqRWV734v6gcjzMs5ANOYuG/QEJH8RqzKZ3AwnFqKWZ/NQmmpG/jqiqw
	PXLXFu2cSFVkZveAt+eGprEUZdbbg9qPs2zvJRh4UdZ5npT3WLfAn+BznexMUv9qSpOuEUCt+ht
	m5oQ90LuRjWM3pEWUCGB8WaJZEiBQmOUIsAnGT6G9rOT3/MDxyITvJ6EC9Ws7sGHPedgY4F/bKd
	pZ/yP4/b6ttQPyoKT/GGO2tdHmnU7jSlD0ZksWkFToeaZk53YBQt/wf2MUboUX5zDri1laYu8rg
	q3O7cHXIPglPEAz/IV8jLBHaefP9XF1Oj6S2bdbCKEIe/zABSbu/l0gmyqKYydd4fMF2jFOHn52
	ns1i3ppiBAXBw4A4YkS67eaAXcwpxiciRLB7OLTJSQ9FV3HVyqeGHgxVSCxBwmWYoeeOUHQKTTs
	zcQ5E
X-Received: by 2002:a17:90b:268c:b0:3b0:cc6f:1046 with SMTP id 98e67ed59e1d1-3b94ca18fdfmr2717150a91.67.1797448427823;
        Wed, 16 Dec 2026 11:13:47 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-55.us-west-2.compute.amazonaws.com. [3.42.157.55])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531d3d9sm11499171a91.17.2026.12.16.11.13.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:13:47 -0800 (PST)
Message-ID: <6b22e2eb.5c53bedf.294e72.8648@mx.google.com>
Date: Wed, 16 Dec 2026 11:13:47 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5050448748010764896=="
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bluez.test.bot@gmail.com
To: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com
Subject: RE: test: functional: Extend discovery, HoG and LE Audio coverage
In-Reply-To: <20261216155413.91596-2-luiz.dentz@gmail.com>
References: <20261216155413.91596-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5050448748010764896==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1245674/

---Test result---

Test Summary:
CheckPatch                    PASS      2.51 seconds
GitLint                       PASS      2.21 seconds
BuildEll                      PASS      13.53 seconds
BluezMake                     PASS      205.93 seconds
MakeCheck                     PASS      12.71 seconds
MakeDistcheck                 PASS      105.10 seconds
CheckValgrind                 PASS      254.93 seconds
CheckSmatch                   PASS      186.04 seconds
bluezmakeextell               PASS      66.78 seconds
TestFunctional                FAIL      1453.51 seconds
IncrementalBuild              PASS      215.29 seconds
ScanBuild                     PASS      754.08 seconds

Details
##############################
Test: TestFunctional - FAIL
Desc: Run test-functional
Output:
FAIL functional.test_a2dp::test_a2dp_open_collision[hosts1-vm2]: pytest_bluezenv.rpc.RemoteError: <pexpect.popen_spawn.PopenSpawn object at 0x7fe9e93baa50>
    searcher: searcher_re:
        0: re.compile(b'Device 00:AA:01:01:00:42')
    <pexpect.popen_spawn.PopenSpawn object at 0x7fe9e93baa50>
    searcher: searcher_re:
        0: re.compile(b'Device 00:AA:01:01:00:42')
    Remote traceback:
        Traceback (most recent call last):
          File "/usr/local/lib/python3.14/dist-packages/pytest_bluezenv/../pytest_bluezenv/rpc.py", line 102, in server_stream
            result = method(*msg["a"], **msg["kw"])
          File "/usr/local/lib/python3.14/dist-packages/pytest_bluezenv/../pytest_bluezenv/env.py", line 256, in call_plugin
            return getattr(self.plugins[name], method)(*a, **kw)
                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^
          File "/usr/local/lib/python3.14/dist-packages/pytest_bluezenv/../pytest_bluezenv/host_plugins.py", line 441, in expect
            ret = ctl.expect(*a, **kw)
          File "/usr/lib/python3/dist-packages/pexpect/spawnbase.py", line 354, in expect
            return self.expect_list(compiled_pattern_list,
                   ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
                    timeout, searchwindowsize, async_)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
          File "/usr/lib/python3/dist-packages/pexpect/spawnbase.py", line 383, in expect_list
            return exp.expect_loop(timeout)
                   ~~~~~~~~~~~~~~~^^^^^^^^^
          File "/usr/lib/python3/dist-packages/pexpect/expect.py", line 181, in expect_loop
            return self.timeout(e)
                   ~~~~~~~~~~~~^^^
          File "/usr/lib/python3/dist-packages/pexpect/expect.py", line 144, in timeout
            raise exc
        pexpect.exceptions.TIMEOUT: <pexpect.popen_spawn.PopenSpawn object at 0x7fe9e93baa50>
        searcher: searcher_re:
            0: re.compile(b'Device 00:AA:01:01:00:42')
        <pexpect.popen_spawn.PopenSpawn object at 0x7fe9e93baa50>
        searcher: searcher_re:
            0: re.compile(b'Device 00:AA:01:01:00:42')
FAIL functional.test_a2dp::test_a2dp_open_collision[hosts1-vm2]: failed on teardown with "pytest_bluezenv.utils.SanitizerWarning: [btvirt] ==217822==ERROR: AddressSanitizer: heap-use-after-free on address 0x6d78f53e0ed0 at pc 0x645c89174f6e bp 0x7ffd92df5ac0 sp 0x7ffd92df5ab0
    READ of size 4 at 0x6d78f53e0ed0 thread T0
        #0 0x645c89174f6d in timeout_callback emulator/timeout.c:47
        #1 0x645c89184015 in timeout_callback src/shared/mainloop.c:271
        #2 0x645c89185146 in mainloop_run src/shared/mainloop.c:125
        #3 0x645c89187a6a in mainloop_run_with_signal src/shared/mainloop-notify.c:196
        #4 0x645c890c21c9 in main emulator/main.c:417
        #5 0x7138f6443600 in __libc_start_call_main ../sysdeps/nptl/libc_start_call_main.h:59
        #6 0x7138f6443717 in __libc_start_main_impl ../csu/libc-start.c:360
        #7 0x645c890c3044 in _start (/home/runner/work/bluez/bluez/src/src/emulator/btvirt+0x156044) (BuildId: e81c2df6b8b1b5d9ad5e181b2f1866057bb860f3)

    0x6d78f53e0ed0 is located 0 bytes inside of 40-byte region [0x6d78f53e0ed0,0x6d78f53e0ef8)
    freed by thread T0 here:
        #0 0x7138f6d813ff in free ../../../../src/libsanitizer/asan/asan_malloc_linux.cpp:51
        #1 0x645c89183d6a in timeout_destroy src/shared/mainloop.c:252

    previously allocated by thread T0 here:
        #0 0x7138f6d8260f in malloc ../../../../src/libsanitizer/asan/asan_malloc_linux.cpp:67
        #1 0x645c891776c5 in util_malloc src/shared/util.c:46

    SUMMARY: AddressSanitizer: heap-use-after-free emulator/timeout.c:47 in timeout_callback
    Shadow bytes around the buggy address:
      0x6d78f53e0c00: fa fa fd fd fd fd fd fd fa fa fd fd fd fd fd fa
      0x6d78f53e0c80: fa fa fd fd fd fd fd fd fa fa fd fd fd fd fd fd
      0x6d78f53e0d00: fa fa fd fd fd fd fd fd fa fa fd fd fd fd fd fa
      0x6d78f53e0d80: fa fa fd fd fd fd fd fa fa fa fd fd fd fd fd fd
      0x6d78f53e0e00: fa fa fd fd fd fd fd fd fa fa fd fd fd fd fd fa
    =>0x6d78f53e0e80: fa fa fd fd fd fd fd fa fa fa[fd]fd fd fd fd fa
      0x6d78f53e0f00: fa fa fd fd fd fd fd fd fa fa fa fa fa fa fa fa
      0x6d78f53e0f80: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
      0x6d78f53e1000: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
      0x6d78f53e1080: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
      0x6d78f53e1100: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
    Shadow byte legend (one shadow byte represents 8 application bytes):
      Addressable:           00
      Partially addressable: 01 02 03 04 05 06 07 
      Heap left redzone:       fa
      Freed heap region:       fd
      Stack left redzone:      f1
      Stack mid redzone:       f2
      Stack right redzone:     f3
      Stack after return:      f5
      Stack use after scope:   f8
      Global redzone:          f9
      Global init order:       f6
      Poisoned by user:        f7
      Container overflow:      fc
      Array cookie:            ac
      Intra object redzone:    bb
      ASan internal:           fe
    ..."
FAIL functional.test_bap::test_bass_past_earbuds_transport_acquire[hosts17-vm3]: AssertionError: Failed to acquire: org.bluez.Error.Failed


https://github.com/bluez/bluez/pull/3060

---
Regards,
Linux Bluetooth


--===============5050448748010764896==--
